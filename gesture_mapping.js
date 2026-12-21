/*
 * gesture_mapping.js  -  bimanual mapping layer for "The Conductor's Space" demo
 * (Linsen Xu). Two sensors only: one on the baton hand, one on the free hand.
 *
 * Input  (OSC via [udpreceive 8000], or messages from the patch)
 *   /conductor/right/acc   ax ay az        baton hand, linear acceleration (m/s^2, gravity removed)
 *   /conductor/right/gyro  gx gy gz        baton hand, angular rate (deg/s)            [received, reserved]
 *   /conductor/left/euler  yaw pitch roll  free hand orientation (degrees)
 *   /conductor/cue         reset | end
 *   tap | release                          SPACE = manual beat, R = manual release (use manual_energy)
 *   drag az el | manual_width v | manual_energy v | calibrate
 *   condition gesture|static|preprog       spatial condition (listening study)
 *   texture point|dialogue|vertical, position i, fermata 0|1        from score.js
 *   logstart <path> | logstop                                        from recorder.js
 *
 * Mapping (the bimanual split of the research proposal)
 *   BATON HAND = accent, dynamics, phrase release
 *       ictus (beat) detection   -> next chord of the score
 *       peak acceleration        -> beat energy -> dynamics (accent level) and vowel colour
 *       running RMS of motion    -> brightness
 *       next ictus after a fermata = the cut-off: a sharp cut-off gives a short release, a gentle one a long fade
 *   FREE HAND = three spatial dimensions only
 *       yaw   -> direction (azimuth)
 *       pitch -> elevation
 *       palm opening (roll) -> width, and with it the diffuse spread
 *   The SCORE chooses the texture (point / dialogue / vertical field); the free hand shapes it.
 *
 * Spatial conditions (same performance, three spatial versions)
 *   gesture  : the free hand drives the space (live, or a replayed take)
 *   static   : one fixed frontal image, no movement
 *   preprog  : a fixed automation written in advance against the score (not the conductor's hand)
 *
 * Outlets
 *   0 -> score.js          beat <energy> <bpm> | release <ms> | reset
 *   1 -> encoder gen~      sx1 sy1 sz1 ... sx8 sy8 sz8 (unit vectors), diffuse
 *   2 -> sources gen~      bright
 *   3 -> conductor_view    sources ... | controls | beat | bpm | intensity | rate | condition | release
 */

inlets = 1;
outlets = 4;

var OUT_SCORE = 0, OUT_ENC = 1, OUT_ENS = 2, OUT_VIEW = 3;

// ---------------- tunable constants ----------------
var MIN_THRESH = 4.0;        // m/s^2: smallest acceleration peak that can count as an ictus
var MAX_PEAK = 30.0;         // m/s^2: peak that maps to full energy
var ROLL_CLOSED = 10.0;      // deg of palm roll for width 0 (closed palm)
var ROLL_OPEN = 150.0;       // deg of palm roll for width 1 (open palm)
var RELEASE_LONG = 3000;     // ms: release after the gentlest cut-off
var RELEASE_SHORT = 300;     // ms: release after the sharpest cut-off
var NSRC = 8;                // choir S A T B + four electronic partials
var LAYOUT_MS = 20;          // the layout is recomputed at 50 Hz
var TEX_TAU = 0.7;           // s: time constant of the move from one texture to the next

// static and pre-programmed conditions
var STATIC = { A: 0, E: 0, W: 0.35, D: 0.30 };
// the pre-programmed plan: fixed keyframes against the score position (beat number), like a fixed-media
// diffusion plan. It follows the same textures as the score, but not the conductor's hand.
var PRE_AZ = [[0, 0], [48, 0], [72, 270], [76, 360]];
var PRE_EL = [[0, 0], [48, 0], [58, 40], [70, 25], [76, 0]];
var PRE_W  = [[0, 0.15], [16, 0.15], [20, 0.55], [48, 0.6], [54, 1.0], [70, 1.0], [76, 0.15]];

// ---------------- state ----------------
var yawOffset = 0, lastLeftYaw = 0;
var handA = 0, handE = 0, handW = 0.1;        // free hand (sensor or mouse)
var manualEnergy = 0.6;
var cond = "gesture";
var texTarget = "point";
var tw = { point: 1, dialogue: 0, vertical: 0 };
var beatIndex = -1, beatTime = 0;
var inFermata = false;
var rot = 0;                                   // slow rotation of the electronic ring (vertical field)
var lastTick = 0, viewCount = 0;

var SMOOTH = 0.55;             // one-pole low-pass on |a| before the peak test (~13 Hz at 100 Hz input)
var mFilt = 0, p1 = 0, p2 = 0, r1 = 0, r2 = 0;
var lastBeat = 0, avgPeak = 12.0, bpm = 0, energy = 0, rms = 0, accCount = 0, viewThrottle = 0;
var beatFlag = 0;

var logging = false, logPath = "", logRows = [], logT0 = 0;

var layoutTask = new Task(layoutTick, this);
layoutTask.interval = LAYOUT_MS;
layoutTask.repeat();

var rateTask = new Task(reportRate, this);
rateTask.interval = 1000;
rateTask.repeat();

function now() { return new Date().getTime(); }
function clamp(v, lo, hi) { return v < lo ? lo : (v > hi ? hi : v); }
function wrap180(a) { a = (a + 180) % 360; if (a < 0) a += 360; return a - 180; }
function ease(t) { return 0.5 - 0.5 * Math.cos(Math.PI * clamp(t, 0, 1)); }
function curve(keys, b) {
    if (b <= keys[0][0]) return keys[0][1];
    for (var i = 1; i < keys.length; i++) {
        if (b <= keys[i][0]) {
            var b0 = keys[i - 1][0], v0 = keys[i - 1][1], b1 = keys[i][0], v1 = keys[i][1];
            return v0 + (v1 - v0) * ease((b - b0) / (b1 - b0));
        }
    }
    return keys[keys.length - 1][1];
}

// ---------------- OSC dispatch ----------------
function anything() {
    var a = arrayfromargs(arguments);
    switch (messagename) {
        case "/conductor/right/acc":   rightAcc(a[0], a[1], a[2]); break;
        case "/conductor/right/gyro":  break;   // reserved for articulation features
        case "/conductor/left/euler":  leftEuler(a[0], a[1], a[2]); break;
        case "/conductor/cue":         cue(a[0]); break;
        default: post("gesture_mapping: unknown message " + messagename + "\n");
    }
}

// ---------------- baton hand: accent, dynamics, phrase release ----------------
function rightAcc(x, y, z) {
    accCount++;
    var m = Math.sqrt(x * x + y * y + z * z);
    var t = now();

    rms += 0.05 * (m * m - rms);
    mFilt += SMOOTH * (m - mFilt);

    // forget loud passages slowly when no beat arrives, so soft beats are found again
    var ioi = bpm > 0 ? 60000 / bpm : 800;
    if (t - lastBeat > 1.5 * ioi) avgPeak = Math.max(MIN_THRESH, avgPeak * 0.995);

    // ictus = local maximum of the smoothed |a| above an adaptive threshold, outside the refractory window
    var thresh = Math.max(MIN_THRESH, 0.45 * avgPeak);
    var refractory = clamp(0.5 * ioi, 180, 600);
    if (p1 > p2 && p1 >= mFilt && p1 > thresh && (t - lastBeat) > refractory) {
        fireBeat(Math.max(m, r1, r2), t);       // energy from the raw peak, so smoothing keeps the calibration
    }
    p2 = p1; p1 = mFilt;
    r2 = r1; r1 = m;

    // continuous intensity -> brightness (and, in the sources, the vowel)
    var intensity = clamp(Math.sqrt(rms) / 12.0, 0, 1);
    outlet(OUT_ENS, "bright", clamp(0.12 + 0.5 * energy + 0.38 * intensity, 0, 1));
    if (++viewThrottle % 4 == 0) outlet(OUT_VIEW, "intensity", intensity);
}

function fireBeat(peak, t) {
    var e = clamp((peak - MIN_THRESH) / (MAX_PEAK - MIN_THRESH), 0, 1);
    avgPeak = 0.75 * avgPeak + 0.25 * peak;
    if (inFermata) {                            // the next ictus after a fermata is the cut-off
        lastBeat = t;
        cutoff(e);
        return;
    }
    var ioi = t - lastBeat;
    if (ioi > 250 && ioi < 2000) {
        var inst = 60000 / ioi;
        bpm = bpm > 0 ? 0.6 * bpm + 0.4 * inst : inst;
    } else if (ioi >= 2000) {
        bpm = 0;                                // a new start: tempo unknown until the next beat
    }
    lastBeat = t;
    energy = e;
    sendBeat(energy);
}

function sendBeat(e) {
    beatFlag = 1;
    outlet(OUT_SCORE, "beat", e, bpm);
    outlet(OUT_VIEW, "beat", e);
    outlet(OUT_VIEW, "bpm", bpm);
}

function cutoff(e) {
    inFermata = false;
    var ms = RELEASE_LONG - (RELEASE_LONG - RELEASE_SHORT) * clamp(e, 0, 1);
    outlet(OUT_SCORE, "release", ms);
    outlet(OUT_VIEW, "release", ms);
}

// ---------------- free hand: direction, elevation, width / diffuse ----------------
function leftEuler(yaw, pitch, roll) {
    lastLeftYaw = yaw;
    handA = wrap180(yaw - yawOffset);
    handE = clamp(pitch, -20, 75);
    handW = clamp((Math.abs(roll) - ROLL_CLOSED) / (ROLL_OPEN - ROLL_CLOSED), 0, 1);
}

// ---------------- messages from the score and the recorder ----------------
function texture(name) { if (name == "point" || name == "dialogue" || name == "vertical") texTarget = name; }
function position(i) { beatIndex = i; beatTime = now(); }
function fermata(v) { inFermata = (v != 0); }
function condition(c) {
    if (c != "gesture" && c != "static" && c != "preprog") { post("gesture_mapping: unknown condition " + c + "\n"); return; }
    cond = c;
    outlet(OUT_VIEW, "condition", c);
}

// ---------------- layout: where each of the 8 sources is ----------------
var POINT_OFF = [0.375, 0.125, -0.125, -0.375];   // S A T B across the width (+ = left)
var V_AZ = [60, 20, -20, -60];                    // vertical field: S A T B around the hand direction

function dir(az, el) {
    el = clamp(el, -20, 85);
    var a = az * Math.PI / 180, e = el * Math.PI / 180;
    return [Math.cos(e) * Math.cos(a), Math.cos(e) * Math.sin(a), Math.sin(e)];
}

function controls() {
    if (cond == "static") return { A: STATIC.A, E: STATIC.E, W: STATIC.W };
    if (cond == "preprog") {
        var b = beatPosition();
        return { A: curve(PRE_AZ, b), E: curve(PRE_EL, b), W: curve(PRE_W, b) };
    }
    return { A: handA, E: handE, W: handW };
}

function beatPosition() {
    if (beatIndex < 0) return 0;
    var ioi = bpm > 0 ? 60000 / bpm : 800;
    return beatIndex + clamp((now() - beatTime) / ioi, 0, 1);
}

function layout(A, E, W) {
    var spreadP = 12 + 60 * W;                 // point: total width of the choir, 12..72 deg
    var sep = 50 + 150 * W;                    // dialogue: angle between the two choirs, 50..200 deg
    var vScale = 0.6 + 1.4 * W;                // vertical field: azimuth spread factor
    var vEl = [30 + E, 20 + 0.9 * E, 10 + 0.6 * E, 0.3 * E];   // S high ... B low
    var out = [];
    for (var i = 0; i < NSRC; i++) {
        var p, d, v;
        if (i < 4) {
            p = dir(A + POINT_OFF[i] * spreadP, E);
            d = dir((i < 2 ? A + sep / 2 : A - sep / 2) + (i % 2 == 0 ? 6 : -6), E);
            v = dir(A + V_AZ[i] * vScale, vEl[i]);
        } else {
            var j = i - 4;
            p = dir(A + POINT_OFF[j] * spreadP * 0.6, E + 25);
            d = dir((j < 2 ? A + sep / 2 : A - sep / 2) + (j % 2 == 0 ? 15 : -15), E + 30);
            v = dir(A + 90 * j + rot, 40 + 0.5 * E);
        }
        var x = tw.point * p[0] + tw.dialogue * d[0] + tw.vertical * v[0];
        var y = tw.point * p[1] + tw.dialogue * d[1] + tw.vertical * v[1];
        var z = tw.point * p[2] + tw.dialogue * d[2] + tw.vertical * v[2];
        var n = Math.sqrt(x * x + y * y + z * z);
        out.push(n > 1e-3 ? [x / n, y / n, z / n] : p);
    }
    return out;
}

function layoutTick() {
    var t = now();
    var dt = lastTick ? Math.min(0.2, (t - lastTick) / 1000) : LAYOUT_MS / 1000;
    lastTick = t;

    // move towards the score's texture (static: always one point)
    var target = (cond == "static") ? "point" : texTarget;
    var k = 1 - Math.exp(-dt / TEX_TAU);
    var name, sum = 0;
    for (name in tw) { tw[name] += ((name == target ? 1 : 0) - tw[name]) * k; sum += tw[name]; }
    for (name in tw) tw[name] /= sum;
    rot = (rot + 15 * dt * tw.vertical) % 360;

    var c = controls();
    var src = layout(c.A, c.E, c.W);
    var diffuse = (cond == "static") ? STATIC.D :
        clamp(0.10 * tw.point + 0.18 * tw.dialogue + 0.35 * tw.vertical + 0.45 * Math.pow(c.W, 1.5), 0, 0.8);

    for (var i = 0; i < NSRC; i++) {
        outlet(OUT_ENC, "sx" + (i + 1), src[i][0]);
        outlet(OUT_ENC, "sy" + (i + 1), src[i][1]);
        outlet(OUT_ENC, "sz" + (i + 1), src[i][2]);
    }
    outlet(OUT_ENC, "diffuse", diffuse);

    if (++viewCount % 2 == 0) {                // the display at 25 Hz
        var flat = ["sources"];
        for (i = 0; i < NSRC; i++) flat.push(src[i][0], src[i][1], src[i][2]);
        outlet(OUT_VIEW, flat);
        outlet(OUT_VIEW, "controls", c.A, c.E, c.W, diffuse);
    }
    if (logging) logRow(t, c, diffuse, src);
}

// ---------------- trajectory log (one CSV per recorded take) ----------------
function logstart(path) {
    logPath = path;
    logRows = [];
    logT0 = now();
    logging = true;
}

function logstop() {
    if (!logging) return;
    logging = false;
    var f = new File(logPath, "write", "TEXT");
    if (!f.isopen) { post("gesture_mapping: cannot write " + logPath + "\n"); return; }
    var head = "t_ms,condition,tex_point,tex_dialogue,tex_vertical,azimuth_deg,elevation_deg,width,diffuse," +
               "beat,beat_energy,bpm,beat_index";
    for (var i = 1; i <= NSRC; i++) head += ",s" + i + "x,s" + i + "y,s" + i + "z";
    f.writeline(head);
    for (i = 0; i < logRows.length; i++) f.writeline(logRows[i]);
    f.close();
    post("gesture_mapping: wrote " + logRows.length + " rows to " + logPath + "\n");
    logRows = [];
}

function logRow(t, c, diffuse, src) {
    var row = [t - logT0, cond, tw.point.toFixed(3), tw.dialogue.toFixed(3), tw.vertical.toFixed(3),
               c.A.toFixed(2), c.E.toFixed(2), c.W.toFixed(3), diffuse.toFixed(3),
               beatFlag, energy.toFixed(3), bpm.toFixed(1), beatIndex];
    beatFlag = 0;
    for (var i = 0; i < NSRC; i++) row.push(src[i][0].toFixed(4), src[i][1].toFixed(4), src[i][2].toFixed(4));
    logRows.push(row.join(","));
}

// ---------------- cues and manual control ----------------
function cue(what) {
    if (what == "reset") {
        bpm = 0; energy = 0; lastBeat = 0; avgPeak = 12.0;
        mFilt = 0; p1 = 0; p2 = 0; r1 = 0; r2 = 0; rms = 0;
        inFermata = false; beatIndex = -1; rot = 0;
        outlet(OUT_SCORE, "reset");
    }
}

function tap() {
    var t = now();
    if (inFermata) { lastBeat = t; cutoff(manualEnergy); return; }
    var ioi = t - lastBeat;
    if (ioi > 250 && ioi < 2000) bpm = bpm > 0 ? 0.6 * bpm + 0.4 * (60000 / ioi) : 60000 / ioi;
    else if (ioi >= 2000) bpm = 0;
    lastBeat = t;
    energy = manualEnergy;
    outlet(OUT_ENS, "bright", clamp(0.15 + 0.7 * energy, 0, 1));
    sendBeat(energy);
}

function release() { cutoff(manualEnergy); }
function drag(a, e) { handA = wrap180(a); handE = clamp(e, -20, 75); }
function manual_width(v) { handW = clamp(v, 0, 1); }
function manual_energy(v) { manualEnergy = clamp(v, 0, 1); }

function calibrate() {
    yawOffset = lastLeftYaw;
    post("gesture_mapping: calibrated (front yaw " + yawOffset.toFixed(1) + ")\n");
}

function reportRate() {
    outlet(OUT_VIEW, "rate", accCount);
    accCount = 0;
}

function loadbang() { outlet(OUT_VIEW, "condition", cond); }
