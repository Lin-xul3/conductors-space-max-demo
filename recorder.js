/*
 * recorder.js  -  one switch records three files of the same take into ./recordings/
 *   <time>_<condition>_binaural.wav               2 ch, headphone mix
 *   <time>_<condition>_ambiX_O3_ACN_SN3D.wav      16 ch, 3rd-order ambiX (decode later on any loudspeaker array)
 *   <time>_<condition>_trajectory.csv             the spatial trajectory (written by gesture_mapping.js)
 *
 * Input   1 = start, 0 = stop  |  condition gesture|static|preprog
 * Outlets 0 -> [sfrecord~ 2]   1 -> [sfrecord~ 16]   2 -> conductor_view (rec ...)
 *         3 -> gesture_mapping (logstart <path> | logstop)
 */

inlets = 1;
outlets = 4;

var recording = false;
var current = "";
var cond = "gesture";

function pad(n) { return (n < 10 ? "0" : "") + n; }

function stamp() {
    var d = new Date();
    return d.getFullYear() + pad(d.getMonth() + 1) + pad(d.getDate()) + "_" +
        pad(d.getHours()) + pad(d.getMinutes()) + pad(d.getSeconds());
}

function folder() {
    var f = this.patcher.filepath;            // e.g. "Macintosh HD:/Users/.../conductors_space_demo.maxpat"
    if (!f) return "";
    return f.substring(0, f.lastIndexOf("/") + 1) + "recordings/";
}

function condition(c) { if (!recording) cond = String(c); }

function msg_int(v) {
    if (v && !recording) start();
    else if (!v && recording) stop();
}

function msg_float(v) { msg_int(v != 0 ? 1 : 0); }

function start() {
    var dir = folder();
    if (!dir) { post("recorder: save the patch first\n"); return; }
    current = stamp() + "_" + cond;
    outlet(0, "samptype", "int24");
    outlet(1, "samptype", "int24");
    outlet(0, "open", dir + current + "_binaural.wav");
    outlet(1, "open", dir + current + "_ambiX_O3_ACN_SN3D.wav");
    outlet(3, "logstart", dir + current + "_trajectory.csv");
    outlet(0, 1);
    outlet(1, 1);
    recording = true;
    outlet(2, "rec", 1, "recordings/" + current);
    post("recorder: recording " + dir + current + "_*\n");
}

function stop() {
    outlet(0, 0);
    outlet(1, 0);
    outlet(3, "logstop");
    recording = false;
    outlet(2, "rec", 0, "recordings/" + current);
    post("recorder: saved " + current + "\n");
}
