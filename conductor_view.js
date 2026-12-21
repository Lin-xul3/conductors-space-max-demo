/*
 * conductor_view.js  -  jsui display for "The Conductor's Space" demo
 * Top view of the listener (front = up, left = screen left). Ring = horizon, centre = overhead.
 * Shows the eight sources (choir S A T B, four electronic partials), the free hand, the texture,
 * the spatial condition, beats, tempo, score position and sensor status.
 * Mouse: click or drag inside the circle to move the free hand (direction and elevation).
 *
 * Messages: sources x1 y1 z1 .. x8 y8 z8 | controls az el width diffuse | beat e | bpm v | intensity v
 *           rate hz | condition c | release ms | pos bar beat chord | texture label.. | act c1 c2 el
 *           fermata 0|1 | section text.. | status text.. | rec on name
 * Outlet:   drag az el
 */

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

inlets = 1;
outlets = 1;

var VOICES = [
    { name: "S", col: [0.98, 0.55, 0.45] },
    { name: "A", col: [0.98, 0.80, 0.40] },
    { name: "T", col: [0.45, 0.80, 0.95] },
    { name: "B", col: [0.68, 0.58, 0.98] }
];
var ELEC = [0.80, 0.98, 0.95];
var BG = [0.11, 0.12, 0.15];
var FG = [0.92, 0.94, 0.96];
var DIM = [0.55, 0.60, 0.68];
var ACCENT = [0.33, 0.78, 0.72];
var COND = {
    gesture: { label: "GESTURE", text: "the free hand moves the space", col: [0.33, 0.78, 0.72] },
    "static": { label: "STATIC", text: "one fixed frontal image", col: [0.62, 0.67, 0.74] },
    preprog: { label: "PRE-PROGRAMMED", text: "fixed automation, not the hand", col: [0.95, 0.70, 0.35] }
};

var target = [];
var shown = [];
for (var i = 0; i < 8; i++) { target.push([1, 0, 0]); shown.push([1, 0, 0]); }
var ctl = { az: 0, el: 0, width: 0.1, diffuse: 0.2 };
var shownDiffuse = 0.2;
var flash = 0, beatEnergy = 0, energyBar = 0;
var tempo = 0, bar = 0, beatInBar = 0, chord = "-";
var motion = 0, imuRate = 0, lastRateTime = 0;
var cond = "gesture", textureLabel = "I  POINT";
var actI = 0, actII = 0, actEl = 0, showI = 0, showII = 0, showEl = 0;
var fermataOn = 0, releaseMs = 0, releaseFlash = 0;
var sectionText = "Press  Play  for the demo, or drag in the circle and press SPACE to beat (R = release).";
var simStatus = "";
var recOn = 0, recName = "";

var anim = new Task(tick, this);
anim.interval = 33;
anim.repeat();

function deg(r) { return r * 180 / Math.PI; }
function rad(d) { return d * Math.PI / 180; }
function clamp(v, lo, hi) { return v < lo ? lo : (v > hi ? hi : v); }

// ---------------- messages ----------------
function sources() {
    var a = arrayfromargs(arguments);
    for (var i = 0; i < 8 && 3 * i + 2 < a.length; i++) target[i] = [a[3 * i], a[3 * i + 1], a[3 * i + 2]];
}
function controls(a, e, w, d) { ctl.az = a; ctl.el = e; ctl.width = w; ctl.diffuse = d; }
function beat(e) { flash = 1; beatEnergy = e; energyBar = Math.max(energyBar, e); }
function bpm(v) { tempo = v; }
function pos(b, bt, c) { bar = b; beatInBar = bt; chord = (c === undefined) ? "-" : String(c); }
function intensity(v) { motion = v; }
function rate(v) { imuRate = v; lastRateTime = new Date().getTime(); }
function condition(c) { if (COND[c]) cond = c; }
function texture() { textureLabel = arrayfromargs(arguments).join(" "); }
function act(a, b, c) { actI = a; actII = b; actEl = c; }
function fermata(v) { fermataOn = v; }
function release(ms) { releaseMs = ms; releaseFlash = 1; fermataOn = 0; }
function section() { sectionText = arrayfromargs(arguments).join(" "); }
function status() { simStatus = arrayfromargs(arguments).join(" "); }
function rec(on, name) { recOn = on; recName = name ? String(name) : ""; }

// ---------------- animation ----------------
function tick() {
    var k = 0.35;
    for (var i = 0; i < 8; i++) {
        for (var c = 0; c < 3; c++) shown[i][c] += (target[i][c] - shown[i][c]) * k;
    }
    shownDiffuse += (ctl.diffuse - shownDiffuse) * 0.2;
    showI += (actI - showI) * 0.2; showII += (actII - showII) * 0.2; showEl += (actEl - showEl) * 0.1;
    flash *= 0.86;
    energyBar *= 0.97;
    releaseFlash *= 0.97;
    mgraphics.redraw();
}

function azEl(v) {
    var n = Math.sqrt(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]);
    if (n < 1e-6) return [0, 0];
    return [deg(Math.atan2(v[1], v[0])), deg(Math.asin(clamp(v[2] / n, -1, 1)))];
}

// ---------------- geometry ----------------
function geom() {
    var s = mgraphics.size;
    var w = s[0], h = s[1];
    var R = Math.min(h * 0.5 - 40, (w - 200) * 0.5 - 16);
    return { w: w, h: h, cx: 16 + R + 14, cy: h * 0.5 - 8, R: R, info: 16 + 2 * R + 46 };
}

// az (deg, + = left), el (deg) -> screen point. Front is up, overhead is the centre.
function toScreen(g, a, e) {
    var r = g.R * (1 - e / 90);
    return [g.cx - r * Math.sin(rad(a)), g.cy - r * Math.cos(rad(a))];
}

// ---------------- drawing helpers ----------------
function rgba(c, a) { mgraphics.set_source_rgba(c[0], c[1], c[2], a === undefined ? 1 : a); }
function text(str, x, y, size, c, a, bold) {
    mgraphics.select_font_face(bold ? "Arial Bold" : "Arial");
    mgraphics.set_font_size(size);
    rgba(c, a);
    mgraphics.move_to(x, y);
    mgraphics.show_text(str);
}
function textCentered(str, x, y, size, c, a, bold) {
    mgraphics.select_font_face(bold ? "Arial Bold" : "Arial");
    mgraphics.set_font_size(size);
    var m = mgraphics.text_measure(str);
    text(str, x - m[0] / 2, y, size, c, a, bold);
}
function circle(x, y, r) { mgraphics.ellipse(x - r, y - r, 2 * r, 2 * r); }
function bar01(x, y, w, h, v, c) {
    rgba([1, 1, 1], 0.08); mgraphics.rectangle_rounded(x, y, w, h, 4, 4); mgraphics.fill();
    rgba(c, 0.95); mgraphics.rectangle_rounded(x, y, Math.max(h, w * clamp(v, 0, 1)), h, 4, 4); mgraphics.fill();
}
function diamond(x, y, r) {
    mgraphics.move_to(x, y - r); mgraphics.line_to(x + r, y); mgraphics.line_to(x, y + r); mgraphics.line_to(x - r, y);
    mgraphics.close_path();
}

// ---------------- paint ----------------
function paint() {
    var g = geom();
    rgba(BG); mgraphics.rectangle(0, 0, g.w, g.h); mgraphics.fill();

    // diffuse halo: grows with the diffuse spread (free-hand width)
    var dv = clamp(shownDiffuse / 0.8, 0, 1);
    for (var i = 6; i >= 1; i--) {
        rgba(ACCENT, 0.035 * dv * (7 - i));
        circle(g.cx, g.cy, g.R + 3 * i * (0.5 + dv));
        mgraphics.fill();
    }

    // dome: horizon ring + 30/60 deg elevation rings
    rgba([0.16, 0.18, 0.22]); circle(g.cx, g.cy, g.R); mgraphics.fill();
    mgraphics.set_line_width(1);
    rgba(DIM, 0.35);
    circle(g.cx, g.cy, g.R); mgraphics.stroke();
    rgba(DIM, 0.18);
    circle(g.cx, g.cy, g.R * 2 / 3); mgraphics.stroke();
    circle(g.cx, g.cy, g.R / 3); mgraphics.stroke();
    mgraphics.move_to(g.cx - g.R, g.cy); mgraphics.line_to(g.cx + g.R, g.cy); mgraphics.stroke();
    mgraphics.move_to(g.cx, g.cy - g.R); mgraphics.line_to(g.cx, g.cy + g.R); mgraphics.stroke();
    text("30°", g.cx + 4, g.cy - g.R * 2 / 3 + 12, 9, DIM, 0.6);
    text("60°", g.cx + 4, g.cy - g.R / 3 + 12, 9, DIM, 0.6);
    textCentered("FRONT", g.cx, g.cy - g.R - 8, 11, DIM, 0.9, true);
    textCentered("BACK", g.cx, g.cy + g.R + 18, 11, DIM, 0.6, true);
    text("L", g.cx - g.R - 16, g.cy + 4, 11, DIM, 0.8, true);
    text("R", g.cx + g.R + 7, g.cy + 4, 11, DIM, 0.8, true);

    // positions on screen
    var pts = [];
    for (i = 0; i < 8; i++) { var ae = azEl(shown[i]); pts.push(toScreen(g, ae[0], ae[1])); }

    // dialogue axis: a line between the two choirs
    if (textureLabel.indexOf("DIALOGUE") >= 0) {
        var c1 = [(pts[0][0] + pts[1][0]) / 2, (pts[0][1] + pts[1][1]) / 2];
        var c2 = [(pts[2][0] + pts[3][0]) / 2, (pts[2][1] + pts[3][1]) / 2];
        rgba(FG, 0.18); mgraphics.set_line_width(2);
        mgraphics.move_to(c1[0], c1[1]); mgraphics.line_to(c2[0], c2[1]); mgraphics.stroke();
    }

    // the free hand (direction and elevation)
    if (cond == "gesture") {
        var hp = toScreen(g, ctl.az, ctl.el);
        rgba(ACCENT, 0.9); mgraphics.set_line_width(2);
        circle(hp[0], hp[1], 7 + 10 * ctl.width); mgraphics.stroke();
    }

    // listener head (nose = front)
    rgba(FG, 0.12 + 0.5 * flash * beatEnergy);
    circle(g.cx, g.cy, 18 + 26 * (1 - flash)); mgraphics.set_line_width(2); mgraphics.stroke();
    rgba([0.30, 0.33, 0.40]);
    circle(g.cx, g.cy, 14); mgraphics.fill();
    mgraphics.move_to(g.cx - 5, g.cy - 12); mgraphics.line_to(g.cx, g.cy - 21); mgraphics.line_to(g.cx + 5, g.cy - 12);
    mgraphics.close_path(); mgraphics.fill();
    mgraphics.rectangle_rounded(g.cx - 18, g.cy - 5, 5, 10, 2, 2); mgraphics.fill();
    mgraphics.rectangle_rounded(g.cx + 13, g.cy - 5, 5, 10, 2, 2); mgraphics.fill();

    // electronic partials (small diamonds)
    for (i = 4; i < 8; i++) {
        var ea = 0.15 + 0.85 * clamp(showEl, 0, 1);
        rgba(ELEC, 0.25 * ea); diamond(pts[i][0], pts[i][1], 11); mgraphics.fill();
        rgba(ELEC, ea); diamond(pts[i][0], pts[i][1], 6); mgraphics.fill();
    }

    // choir voices: the choir that is not singing is dimmed
    for (var v = 0; v < 4; v++) {
        var on = (v < 2) ? showI : showII;
        var alpha = 0.30 + 0.70 * clamp(on, 0, 1);
        var rr0 = 10 + 7 * flash * (0.4 + beatEnergy) * on;
        rgba(VOICES[v].col, 0.22 * alpha); circle(pts[v][0], pts[v][1], rr0 + 7); mgraphics.fill();
        rgba(VOICES[v].col, alpha); circle(pts[v][0], pts[v][1], rr0); mgraphics.fill();
        textCentered(VOICES[v].name, pts[v][0], pts[v][1] + 4, 11, BG, 1, true);
    }

    // ---------------- info column ----------------
    var x = g.info, y = 22;
    var cd = COND[cond];
    rgba(cd.col, 0.18); mgraphics.rectangle_rounded(x - 6, y - 14, 172, 40, 6, 6); mgraphics.fill();
    text("CONDITION", x, y, 9, DIM, 1, true);
    text(cd.label, x, y + 18, 15, cd.col, 1, true);
    y += 44;
    text("TEXTURE (score)", x, y, 9, DIM, 1, true);
    text(textureLabel, x, y + 19, 14, FG, 1, true);
    y += 36;
    text("TEMPO", x, y, 9, DIM, 1, true);
    text(tempo > 0 ? Math.round(tempo) + "" : "--", x, y + 27, 26, FG, 1, true);
    text("bpm", x + 52, y + 27, 11, DIM, 1);
    text("BAR | BEAT", x + 88, y, 9, DIM, 1, true);
    text(bar > 0 ? (bar + " | " + beatInBar) : "--", x + 88, y + 20, 15, FG, 1, true);
    text(chord, x + 88, y + 37, 12, ACCENT, 1, true);
    y += 52;
    text("BATON  energy / motion", x, y, 9, DIM, 1, true);
    bar01(x, y + 6, 160, 8, energyBar, [0.98, 0.70, 0.35]);
    bar01(x, y + 18, 160, 8, motion, [0.95, 0.85, 0.45]);
    y += 36;
    if (fermataOn) {
        text("FERMATA  hold … cut-off", x, y + 2, 11, [0.98, 0.70, 0.35], 1, true);
    } else if (releaseFlash > 0.05) {
        text("RELEASE  " + (releaseMs / 1000).toFixed(1) + " s", x, y + 2, 11, [0.98, 0.70, 0.35], releaseFlash, true);
    }
    y += 20;
    text(cond == "gesture" ? "FREE HAND" : (cond == "static" ? "SPACE  (fixed)" : "SPACE  (automation)"), x, y, 9, DIM, 1, true);
    text("direction  " + Math.round(ctl.az) + "°", x, y + 17, 12, FG);
    text("elevation  " + Math.round(ctl.el) + "°", x, y + 33, 12, FG);
    text("width      " + Math.round(100 * ctl.width) + "%", x, y + 49, 12, FG);
    text("diffuse", x, y + 66, 10, DIM, 1);
    bar01(x + 48, y + 58, 112, 8, ctl.diffuse / 0.8, ACCENT);
    y += 86;
    var live = (new Date().getTime() - lastRateTime) < 2500 && imuRate > 0;
    text("IMU STREAM  (2 sensors)", x, y, 9, DIM, 1, true);
    rgba(live ? ACCENT : [0.5, 0.5, 0.5]); circle(x + 5, y + 13, 5); mgraphics.fill();
    text(live ? (imuRate + " Hz  OSC :8000") : "no sensor data", x + 16, y + 17, 12, live ? FG : DIM);
    if (simStatus) text(simStatus, x, y + 34, 10, DIM);
    y += 48;
    if (recOn) {
        rgba([0.95, 0.30, 0.30]); circle(x + 5, y + 4, 6); mgraphics.fill();
        text("REC", x + 16, y + 9, 12, [0.95, 0.30, 0.30], 1, true);
        text(recName, x, y + 25, 9, DIM);
    } else if (recName) {
        text("saved: " + recName, x, y + 9, 9, DIM);
    }

    // section / hint line
    text(sectionText, 16, g.h - 12, 12, FG, 0.9);
}

// ---------------- mouse = manual free hand ----------------
function mouseToSpace(x, y) {
    var g = geom();
    var dx = x - g.cx, dy = y - g.cy;
    var r = Math.sqrt(dx * dx + dy * dy) / g.R;
    if (r > 1.25) return;
    var a = deg(Math.atan2(-dx, -dy));
    var e = clamp(90 * (1 - r), -20, 75);
    outlet(0, "drag", a, e);
}

function onclick(x, y, but, cmd, shift, capslock, option, ctrl) { mouseToSpace(x, y); }
function ondrag(x, y, but, cmd, shift, capslock, option, ctrl) { if (but) mouseToSpace(x, y); }
