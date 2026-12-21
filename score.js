/*
 * score.js  -  beat-stepped score for "The Conductor's Space" demo
 * Each detected ictus plays the next chord. The score is an original 20-bar study in D minor (4/4, one chord
 * per beat), written so that its form is spatial: the spatial texture is part of the composition.
 *
 *   I    bars 1-4    POINT          full choir, piano: one intimate source, close and in front
 *   II   bars 5-12   DIALOGUE       choir I (S A) and choir II (T B) answer each other bar by bar,
 *                                   then every beat (stretto); the electronic layer enters
 *   III  bars 13-18  VERTICAL FIELD full choir + electronics, forte: the sound rises and surrounds
 *   Coda bars 19-20  POINT          back to one source in front; the last chord (D major) is a fermata
 *
 * The conductor shapes all of it: tempo and rubato (when each chord comes), dynamics (beat energy),
 * vowel colour (energy and motion), the cut-off of the fermata, and the space (free hand).
 *
 * Input   beat <energy 0..1> <bpm>  |  release <ms>  |  reset
 * Outlets 0 -> sources gen~      n1 n2 n3 n4 (MIDI notes: S A T B)
 *         1 -> [line~] choir I   (S A)  envelope
 *         2 -> [line~] choir II  (T B)  envelope
 *         3 -> [line~] electronics envelope
 *         4 -> conductor_view    pos | texture | act | fermata
 *         5 -> gesture_mapping   texture | position | fermata
 */

inlets = 1;
outlets = 6;

var SCORE = [
    // I  POINT  (bars 1-4)
    [69, 65, 62, 50], [67, 64, 60, 52], [65, 62, 57, 53], [64, 61, 57, 45],
    [65, 62, 57, 50], [67, 62, 58, 46], [69, 65, 60, 45], [69, 65, 62, 50],
    [70, 65, 62, 46], [69, 65, 60, 45], [67, 62, 58, 43], [65, 62, 57, 41],
    [64, 61, 57, 45], [65, 62, 57, 50], [64, 62, 57, 45], [64, 61, 57, 45],
    // II  DIALOGUE  (bars 5-12): odd bars choir I, even bars choir II, bars 11-12 every beat
    [69, 65, 60, 53], [72, 69, 65, 57], [74, 70, 65, 58], [72, 69, 65, 60],
    [72, 69, 57, 41], [72, 69, 60, 45], [72, 69, 62, 46], [72, 69, 64, 48],
    [72, 69, 60, 48], [74, 70, 62, 46], [77, 74, 62, 50], [76, 72, 64, 48],
    [76, 72, 60, 45], [76, 72, 62, 46], [76, 72, 65, 50], [76, 72, 64, 48],
    [77, 74, 65, 50], [79, 76, 64, 48], [76, 73, 64, 45], [74, 69, 62, 50],
    [74, 69, 65, 50], [74, 69, 67, 48], [74, 69, 64, 45], [74, 69, 62, 50],
    [74, 70, 65, 46], [74, 70, 62, 43], [76, 72, 64, 48], [76, 73, 64, 45],
    [77, 74, 65, 50], [77, 74, 65, 46], [76, 72, 70, 52], [76, 73, 67, 45],
    // III  VERTICAL FIELD  (bars 13-18)
    [77, 69, 62, 50], [77, 69, 65, 48], [74, 70, 65, 46], [74, 70, 65, 43],
    [76, 72, 67, 48], [77, 72, 69, 53], [77, 74, 69, 50], [77, 74, 65, 46],
    [79, 74, 67, 43], [79, 76, 67, 52], [77, 72, 69, 53], [76, 73, 69, 49],
    [74, 69, 65, 50], [74, 70, 65, 46], [74, 70, 62, 41], [74, 69, 64, 45],
    [73, 69, 64, 45], [74, 69, 65, 50], [74, 70, 65, 46], [72, 69, 65, 48],
    [70, 67, 62, 43], [69, 65, 62, 41], [67, 64, 61, 45], [64, 61, 57, 45],
    // Coda  POINT  (bars 19-20)
    [65, 62, 57, 50], [65, 62, 58, 50], [67, 62, 58, 50], [67, 61, 57, 49],
    [66, 62, 57, 50]
];

var CHORDS = [
    "Dm", "C/E", "Dm/F", "A", "Dm", "Gm/B\u266d", "F/A", "Dm", "B\u266d", "F/A", "Gm", "Dm/F", "A", "Dm", "Asus4", "A",
    "F", "F/A", "B\u266d", "F/C", "F", "F/A", "B\u266d", "C", "F/C", "B\u266d", "Dm", "C", "Am", "B\u266d", "Dm", "C",
    "Dm", "C", "A", "Dm", "Dm", "C", "A", "D", "B\u266d", "Gm", "C", "A", "Dm", "B\u266d", "C7/E", "A7",
    "Dm", "Dm/C", "B\u266d", "Gm7", "C", "F", "Dm", "B\u266d", "Gm", "C/E", "F", "A/C\u266f", "Dm", "B\u266d", "Gm7/F", "Asus4",
    "A", "Dm", "B\u266d", "F/C", "Gm", "Dm/F", "A7", "A",
    "Dm", "B\u266d/D", "Gm/D", "A7/C\u266f", "D"
];

var BEATS_PER_BAR = 4;
var FERMATA_AT = 76;                   // the final D major chord

// texture of each beat (spatial form)
function textureAt(i) {
    if (i < 16) return "point";
    if (i < 48) return "dialogue";
    if (i < 72) return "vertical";
    return "point";
}
function textureLabel(i) {
    if (i < 16) return "I  POINT";
    if (i < 40) return "II  DIALOGUE";
    if (i < 48) return "II  DIALOGUE (stretto)";
    if (i < 72) return "III  VERTICAL FIELD";
    return "CODA  POINT";
}
// which choir sings: 1 = choir I (S A), 2 = choir II (T B), 3 = both
function choirsAt(i) {
    if (i < 16 || i >= 48) return 3;
    if (i < 40) return (Math.floor((i - 16) / 4) % 2 == 0) ? 1 : 2;   // answer bar by bar
    return (i % 2 == 0) ? 1 : 2;                                       // stretto: every beat
}
// level of the electronic layer
function electronicsAt(i) {
    if (i < 32) return 0.0;
    if (i < 40) return 0.25;
    if (i < 48) return 0.45;
    if (i < 64) return 1.0;
    if (i < 72) return 0.6;
    return 0.25;
}

var index = -1;
var inFermata = false;
var releaseTask = new Task(timeoutRelease, this);

function beat(energy, bpm) {
    index = (index + 1) % SCORE.length;
    var chord = SCORE[index];
    for (var v = 0; v < 4; v++) outlet(0, "n" + (v + 1), chord[v]);

    var downbeat = (index % BEATS_PER_BAR) == 0;
    var peak = 0.1 + 0.9 * energy;             // about 11 dB between piano and forte beats
    if (downbeat) peak = Math.min(1.0, peak * 1.12);
    var attack = 10 + 35 * (1 - energy);       // soft beats speak more gently
    var fermata = (index == FERMATA_AT);
    var env = fermata ? [peak, attack, peak * 0.85, 900] : [peak, attack, peak * 0.62, 260];

    var who = choirsAt(index);
    outlet(1, (who & 1) ? env : [0.0, 450]);
    outlet(2, (who & 2) ? env : [0.0, 450]);
    outlet(3, electronicsAt(index) * (0.55 + 0.45 * energy), 700);

    outlet(4, "pos", Math.floor(index / BEATS_PER_BAR) + 1, (index % BEATS_PER_BAR) + 1, CHORDS[index]);
    outlet(4, "texture", textureLabel(index));
    outlet(4, "act", (who & 1) ? 1 : 0, (who & 2) ? 1 : 0, electronicsAt(index));
    outlet(5, "texture", textureAt(index));
    outlet(5, "position", index);

    releaseTask.cancel();
    if (fermata) {
        // hold until the conductor's cut-off (gesture_mapping sends "release <ms>")
        inFermata = true;
        outlet(4, "fermata", 1);
        outlet(5, "fermata", 1);
    } else {
        // no further beat -> the ensemble releases (the conductor has stopped)
        var ioi = bpm > 0 ? 60000 / bpm : 1000;
        releaseTask.schedule(Math.max(1200, 2.2 * ioi));
    }
}

// the conductor's cut-off: a sharp cut-off gives a short release, a gentle one a long fade
function release(ms) {
    releaseTask.cancel();
    ms = Math.max(80, ms);
    outlet(1, 0.0, ms);
    outlet(2, 0.0, ms);
    outlet(3, 0.0, ms * 1.5);
    outlet(4, "pos", 0, 0, "-");
    outlet(4, "act", 0, 0, 0);
    if (inFermata) {                           // end of the piece: the next beat starts again from bar 1
        inFermata = false;
        index = -1;
        outlet(4, "fermata", 0);
        outlet(5, "fermata", 0);
    }
}

function timeoutRelease() {
    outlet(1, 0.0, 1800);
    outlet(2, 0.0, 1800);
    outlet(3, 0.0, 2500);
    outlet(4, "pos", 0, 0, "-");
    outlet(4, "act", 0, 0, 0);
}

function reset() {
    index = -1;
    inFermata = false;
    releaseTask.cancel();
    outlet(1, 0.0, 120);                       // silence any chord still sounding
    outlet(2, 0.0, 120);
    outlet(3, 0.0, 120);
    outlet(4, "pos", 0, 0, "-");
    outlet(4, "act", 0, 0, 0);
    outlet(4, "texture", "I  POINT");
    outlet(4, "fermata", 0);
    outlet(5, "fermata", 0);
    outlet(5, "texture", "point");
    outlet(5, "position", -1);
}
