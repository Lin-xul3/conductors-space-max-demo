/*
 * simulator.js  -  a scripted conducting performance of the 20-bar study, sent as OSC over UDP
 *
 * Stands in for the two wearable IMUs (baton hand, free hand) until the ESP32 hardware is built.
 * It sends exactly the messages the hardware will send, so the Max patch cannot tell the difference.
 *
 *   /conductor/right/acc   ax ay az        (m/s^2, gravity removed)  100 Hz
 *   /conductor/right/gyro  gx gy gz        (deg/s)                   100 Hz
 *   /conductor/left/euler  yaw pitch roll  (deg)                     100 Hz
 *   /conductor/cue         reset | end
 *
 * The performance is deterministic (fixed random seed), so every run sends the same sensor data.
 * "render3" uses this to record the same performance three times, once per spatial condition
 * (gesture, static, pre-programmed): the stimuli of the listening study.
 *
 * In Max:      [node.script simulator.js @autostart 1]  then send "play" / "stop" / "render3" / "port 8000"
 * In terminal: node simulator.js [--port 8000] [--host 127.0.0.1] [--render3]
 */

const dgram = require("dgram");

let maxApi = null;
try { maxApi = require("max-api"); } catch (e) { maxApi = null; }

const FRAME_RATE = 100;
const PREP_TIME = 3.0;       // s of stillness before the first beat
const N_BEATS = 77;          // the 20-bar study (the last chord is a fermata)
const HOLD_TIME = 2.8;       // s the baton holds the fermata
const CUT_PEAK = 10.0;       // m/s^2: a gentle cut-off (long release)
const RELEASE_TAIL = 4.5;    // s after the cut-off
const CONDITIONS = ["gesture", "static", "preprog"];

let host = "127.0.0.1";
let port = 8000;

// ---------------------------------------------------------------- OSC encoding
function oscString(s) {
    const b = Buffer.from(s + "\0", "utf8");
    const pad = (4 - (b.length % 4)) % 4;
    return Buffer.concat([b, Buffer.alloc(pad)]);
}
function oscMessage(address, args) {
    let tags = ",";
    const parts = [];
    for (const a of args) {
        if (typeof a === "string") { tags += "s"; parts.push(oscString(a)); }
        else if (typeof a === "object" && a !== null && "int" in a) {
            tags += "i"; const b = Buffer.alloc(4); b.writeInt32BE(a.int, 0); parts.push(b);
        } else { tags += "f"; const b = Buffer.alloc(4); b.writeFloatBE(a, 0); parts.push(b); }
    }
    return Buffer.concat([oscString(address), oscString(tags), ...parts]);
}

// ---------------------------------------------------------------- the score of gestures
// Everything is written in musical time (beat number), like a conductor's score.
const lerp = (a, b, t) => a + (b - a) * t;
const ease = (t) => 0.5 - 0.5 * Math.cos(Math.PI * Math.min(1, Math.max(0, t)));

// piecewise curve over beat position b: keys = [[beat, value], ...], eased between keys
function curve(keys, b) {
    if (b <= keys[0][0]) return keys[0][1];
    for (let i = 1; i < keys.length; i++) {
        if (b <= keys[i][0]) {
            const [b0, v0] = keys[i - 1], [b1, v1] = keys[i];
            return lerp(v0, v1, ease((b - b0) / (b1 - b0)));
        }
    }
    return keys[keys.length - 1][1];
}

// baton hand
const TEMPO = [[0, 66], [16, 72], [40, 80], [48, 86], [56, 84], [68, 76], [72, 66], [76, 56]];        // bpm
const PEAK  = [[0, 7.5], [16, 9], [24, 12], [40, 17], [48, 22], [56, 26], [62, 26], [68, 16], [72, 9], [76, 7]]; // ictus m/s^2
// free hand: direction (yaw, continuous), elevation (pitch), palm opening (roll)
const AZ    = [[0, 0], [16, 0], [22, 35], [30, -25], [38, 25], [44, -15], [48, 0], [64, 150], [76, 360]];
const EL    = [[0, 0], [16, 0], [40, 8], [48, 12], [56, 45], [62, 60], [68, 40], [72, 12], [76, 0]];
const ROLL  = [[0, 15], [16, 18], [22, 70], [40, 100], [48, 120], [54, 150], [66, 150], [72, 40], [76, 15]];

function caption(b) {
    if (b < 16) return "I  Point: one choir, close and in front (palm closed, piano)";
    if (b < 40) return "II  Dialogue: two choirs answer each other; the free hand turns the axis";
    if (b < 48) return "II  Stretto: the answers come on every beat";
    if (b < 72) return "III  Vertical field: the hand rises and opens; the sound surrounds you";
    return "Coda: back to one point in front";
}

function buildBeatTimes() {
    const t = [];
    let now = PREP_TIME;
    for (let i = 0; i < N_BEATS; i++) {
        t.push(now);
        now += 60 / curve(TEMPO, i);
    }
    return t;
}

function timeline() {
    const beats = buildBeatTimes();
    const cut = beats[N_BEATS - 1] + HOLD_TIME;
    return { beats, cut, end: cut + RELEASE_TAIL };
}

// ---------------------------------------------------------------- player
let sock = null, ctl = null, timer = null, startNs = 0n, frame = 0, lastCaption = "";
let tl = null, onFinish = null, rendering = false, abortRender = false;
let noiseSeed = 12345;
function rnd() { noiseSeed = (noiseSeed * 1103515245 + 12345) & 0x7fffffff; return noiseSeed / 0x7fffffff; }
function gauss() { return Math.sqrt(-2 * Math.log(rnd() + 1e-12)) * Math.cos(2 * Math.PI * rnd()); }
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function say(kind, text) {
    if (maxApi) maxApi.outlet(kind, text);
    else console.log(`[${kind}] ${text}`);
}

function send(address, args) { if (sock) sock.send(oscMessage(address, args), port, host); }

function sendRemote(address, args) {
    if (!ctl) ctl = dgram.createSocket("udp4");
    ctl.send(oscMessage(address, args), port, host);
}

// continuous beat position at time t (fractional beat index)
function beatPosition(t) {
    const bt = tl.beats;
    if (t <= bt[0]) return 0;
    for (let i = 1; i < bt.length; i++) {
        if (t < bt[i]) return (i - 1) + (t - bt[i - 1]) / (bt[i] - bt[i - 1]);
    }
    return N_BEATS - 1 + Math.min(1, (t - bt[N_BEATS - 1]) / 1.0);
}

function renderFrame(t) {
    const bt = tl.beats;
    const b = beatPosition(t);
    const beating = t >= bt[0] - 0.4 && t <= bt[N_BEATS - 1] + 0.3;

    // baton hand: smooth pattern motion + a sharp deceleration peak at each ictus; the cut-off after the fermata
    let ax = 0, ay = 0, az = 0;
    if (beating) {
        const peak = curve(PEAK, b);
        const ph = 2 * Math.PI * b;
        ax = 0.18 * peak * Math.sin(ph);
        ay = 0.12 * peak * Math.sin(2 * ph + 0.7);
        az = 0.15 * peak * Math.cos(ph);
        for (let i = 0; i < N_BEATS; i++) {
            const dt = t - bt[i];
            if (dt > -0.08 && dt < 0.08) {
                const accent = (i % 4 === 0) ? 1.12 : 1.0;
                const p = curve(PEAK, i) * accent * Math.exp(-0.5 * (dt / 0.018) ** 2);
                az += p * 0.95; ax += p * 0.25;
            }
        }
    }
    const dc = t - tl.cut;
    if (dc > -0.08 && dc < 0.08) {
        const p = CUT_PEAK * Math.exp(-0.5 * (dc / 0.018) ** 2);
        az += p * 0.95; ax += p * 0.25;
    }
    ax += 0.25 * gauss(); ay += 0.25 * gauss(); az += 0.25 * gauss();
    send("/conductor/right/acc", [ax, ay, az]);
    send("/conductor/right/gyro", [ax * 9, ay * 9, az * 6]);

    // free hand: direction (yaw), elevation (pitch) and palm opening (roll), with a little human tremor
    let yaw = curve(AZ, b) + 0.8 * gauss();
    yaw = ((yaw + 180) % 360 + 360) % 360 - 180;
    send("/conductor/left/euler", [yaw, curve(EL, b) + 0.5 * gauss(), curve(ROLL, b) + 0.8 * gauss()]);

    // captions
    let text;
    if (t < bt[0]) text = "0  Preparation: the conductor raises the baton";
    else if (t < bt[N_BEATS - 1] + 0.4) text = caption(b);
    else if (t < tl.cut) text = "Fermata: the baton holds the last chord";
    else text = "Release: a gentle cut-off, a long fade";
    if (text !== lastCaption) { lastCaption = text; say("section", text); }
}

function play() {
    stop(true);
    sock = dgram.createSocket("udp4");
    tl = timeline();
    frame = 0; lastCaption = ""; noiseSeed = 12345;
    send("/conductor/cue", ["reset"]);
    say("status", `playing ${tl.end.toFixed(0)} s -> ${host}:${port}`);
    startNs = process.hrtime.bigint();
    timer = setInterval(() => {
        const t = Number(process.hrtime.bigint() - startNs) / 1e9;
        while (frame / FRAME_RATE <= t) {
            const ft = frame / FRAME_RATE;
            if (ft > tl.end) { finish(); return; }
            renderFrame(ft);
            frame++;
        }
    }, 4);
}

function finish() {
    send("/conductor/cue", ["end"]);
    if (!rendering) say("section", "Finished. Press Play to run it again.");
    stop(false);
}

function stop(quiet) {
    if (timer) { clearInterval(timer); timer = null; }
    if (sock) { const s = sock; sock = null; setTimeout(() => s.close(), 50); }
    if (!quiet && !rendering) say("status", "stopped");
    if (onFinish) { const f = onFinish; onFinish = null; f(); }
    if (!maxApi && quiet === false && !rendering) setTimeout(() => process.exit(0), 200);
}

function playOnce() {
    return new Promise((resolve) => { play(); onFinish = resolve; });
}

// the same performance, recorded once per spatial condition
async function render3() {
    if (rendering) return;
    rendering = true; abortRender = false;
    try {
        sendRemote("/demo/dsp", [{ int: 1 }]);
        await sleep(600);
        for (const c of CONDITIONS) {
            if (abortRender) break;
            say("status", `rendering condition: ${c}`);
            sendRemote("/demo/condition", [c]);
            await sleep(500);
            sendRemote("/demo/record", [{ int: 1 }]);
            await sleep(300);
            await playOnce();
            await sleep(800);
            sendRemote("/demo/record", [{ int: 0 }]);
            await sleep(1500);
        }
        sendRemote("/demo/condition", ["gesture"]);
        say("section", abortRender ? "Rendering stopped." : "Rendered three takes (gesture, static, pre-programmed) into recordings/");
        say("status", "ready");
    } finally {
        rendering = false;
        if (!maxApi) setTimeout(() => process.exit(0), 300);
    }
}

// ---------------------------------------------------------------- entry points
if (maxApi) {
    maxApi.addHandler("play", () => { if (!rendering) play(); });
    maxApi.addHandler("stop", () => {
        if (rendering) { abortRender = true; sendRemote("/demo/record", [{ int: 0 }]); }
        stop(false); say("section", "Stopped.");
    });
    maxApi.addHandler("render3", () => { render3(); });
    maxApi.addHandler("port", (p) => { port = Number(p); say("status", `OSC target ${host}:${port}`); });
    maxApi.addHandler("host", (h) => { host = String(h); say("status", `OSC target ${host}:${port}`); });
    say("status", "simulator ready");
} else {
    const argv = process.argv.slice(2);
    let r3 = false;
    for (let i = 0; i < argv.length; i++) {
        if (argv[i] === "--port") port = Number(argv[++i]);
        else if (argv[i] === "--host") host = String(argv[++i]);
        else if (argv[i] === "--render3") r3 = true;
    }
    if (r3) render3(); else play();
}
