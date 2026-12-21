"""Generates conductors_space_demo.maxpat (three gen~ DSP blocks + UI) for Max 9.

The Conductor's Space, demo v2 (follows the December 2026 research proposal):
two hand sensors only; baton hand = accent, dynamics, phrase release;
free hand = direction, elevation, width / diffuse spread; three composed spatial textures
(point, dialogue, vertical field); three spatial conditions for the listening study
(gesture, static, pre-programmed).

Run:  python3 tools/build_patch.py      (pure Python 3, no packages)
Note: this OVERWRITES ../conductors_space_demo.maxpat. If you have edited the patch in Max,
      save it under another name first, or copy only the gen~ code you need.
"""
import json, math, os, sys
sys.path.insert(0, os.path.dirname(__file__))
from hoa_math import (SPEAKERS, MAXRE, decoder_matrix, ear_params, shelf_gain_db,
                      HEAD_A, SOUND_C, OMEGA0, NCH, hadamard, fdn_gains,
                      FDN_LEN, FDN_SIGN, FDN_DAMP_HZ, DIFFUSE_W, WET_GAIN)

OUT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PATCH_NAME = "conductors_space_demo.maxpat"


def num(x):
    s = "%.9f" % x
    s = s.rstrip("0").rstrip(".")
    if s in ("-0", "", "-"):
        s = "0"
    if "." not in s:
        s += ".0"
    return s


def signed(c, expr):
    """' + 0.5*expr' / ' - 0.5*expr' (never '+ -')."""
    return (" - " if c < 0 else " + ") + num(abs(c)) + "*" + expr


def lincomb(pairs):
    """sum of c*expr without '+ -' sequences."""
    out = ""
    for c, e in pairs:
        out += signed(c, e)
    out = out.strip()
    return out[2:] if out.startswith("+ ") else "-" + out[2:] if out.startswith("- ") else out


def affine(a, b, var):
    """a + (b - a)*var as a GenExpr string."""
    return num(a) if abs(b - a) < 1e-12 else num(a) + signed(b - a, var)


def sh_exprs(x, y, z):
    """SN3D/ACN harmonics 1..15 as GenExpr strings (channel 0 is 1)."""
    return [
        None,
        f"{y}", f"{z}", f"{x}",
        f"1.732050808*{x}*{y}", f"1.732050808*{y}*{z}", f"0.5*(3*{z}*{z} - 1)",
        f"1.732050808*{x}*{z}", f"0.866025404*({x}*{x} - {y}*{y})",
        f"0.790569415*{y}*(3*{x}*{x} - {y}*{y})", f"3.872983346*{x}*{y}*{z}",
        f"0.612372436*{y}*(5*{z}*{z} - 1)", f"0.5*{z}*(5*{z}*{z} - 3)",
        f"0.612372436*{x}*(5*{z}*{z} - 1)", f"1.936491673*{z}*({x}*{x} - {y}*{y})",
        f"0.790569415*{x}*({x}*{x} - 3*{y}*{y})",
    ]


# ------------------------------------------------------------------ gen~ 1: choir + electronics
VOICE_NAMES = ["S", "A", "T", "B"]
VOICE_NOTES = [69, 65, 62, 50]
VOICE_LEVEL = [0.36, 0.36, 0.38, 0.85]     # set so each voice matches the v1 demo's loudness (tools/calibrate note)
VOICE_ENV = [1, 1, 2, 2]                   # choir I = S + A (in1), choir II = T + B (in2)
VIB_RATE = [5.3, 5.0, 5.6, 4.8]
VIB_DEPTH = 0.0035
DETUNE = [0.0031, 0.0027, 0.0034, 0.0024]
BREATH = 0.02
# Vowel formants (F1-F3: Hz, bandwidth Hz, level dB) for /o/ (soft) and /a/ (open), after the classic
# singing-voice formant tables. The vowel opens from /o/ to /a/ as the baton's energy rises.
FORMANTS = {
    "S": {"o": ((450, 800, 2830), (70, 80, 100), (0, -11, -22)), "a": ((800, 1150, 2900), (80, 90, 120), (0, -6, -32))},
    "A": {"o": ((450, 800, 2830), (70, 80, 100), (0, -9, -16)), "a": ((800, 1150, 2800), (80, 90, 120), (0, -4, -20))},
    "T": {"o": ((400, 800, 2600), (40, 80, 100), (0, -10, -12)), "a": ((650, 1080, 2650), (80, 90, 120), (0, -6, -7))},
    "B": {"o": ((400, 750, 2400), (40, 80, 100), (0, -11, -21)), "a": ((600, 1040, 2250), (60, 70, 110), (0, -7, -9))},
}
SHIM_SRC = [1, 2, 3, 4]          # each electronic partial follows one choir voice ...
SHIM_OFFSET = [12, 12, 24, 36]   # ... this many semitones higher
SHIM_TREM = [0.13, 0.19, 0.23, 0.29]
SHIM_RATIO = 3.0                 # FM modulator : carrier
SHIM_LEVEL = 0.045


def gen_ensemble():
    L = ["// CHOIR + ELECTRONICS  8 sources, one per output.",
         "// out1-4: choir voices S A T B. Each voice: two detuned band-limited saws (polyBLEP, a small 'section'),",
         "//         a one-pole glottal tilt, breath noise, then three parallel formant band-passes (TPT state-variable).",
         "//         The vowel opens from /o/ to /a/ with the baton's energy ('bright').",
         "// out5-8: electronic layer. Four FM partials (ratio 3) that follow the choir notes an octave or more higher,",
         "//         each with a slow tremolo. Spatialised as an overhead ring in the vertical-field texture.",
         "// in1 = envelope of choir I (S, A), in2 = envelope of choir II (T, B), in3 = envelope of the electronics.",
         "// Params: n1..n4 = MIDI notes (set per beat by score.js); bright = 0..1 (baton energy and motion).",
         ""]
    for i, n in enumerate(VOICE_NOTES, 1):
        L.append(f"Param n{i}({n});")
    L.append("Param bright(0.3);")
    for i, n in enumerate(VOICE_NOTES, 1):
        f0 = 440 * 2 ** ((n - 69) / 12)
        L.append(f"History fq{i}({num(f0)}); History tl{i}(0);")
        L.append(f"History pa{i}({num(0.11 * i)}); History pb{i}({num(0.37 * i % 1)}); History lv{i}({num(0.23 * i)});")
        for k in range(1, 4):
            L.append(f"History fsa{i}{k}(0); History fsb{i}{k}(0);")
    for j in range(1, 5):
        f = 440 * 2 ** ((VOICE_NOTES[SHIM_SRC[j - 1] - 1] + SHIM_OFFSET[j - 1] - 69) / 12)
        L.append(f"History hf{j}({num(f)}); History hp{j}(0); History hm{j}(0); History ht{j}({num(0.21 * j)});")
    L.append("History brs(0.3);")
    L += ["",
          "glide = 1 - exp(-1/(0.025*samplerate));",
          "gsh = 1 - exp(-1/(0.12*samplerate));",
          "kb = 1 - exp(-1/(0.06*samplerate));",
          "brn = brs + (clamp(bright, 0, 1) - brs)*kb;",
          "brs = brn;",
          "vo = clamp((brn - 0.15)/0.7, 0, 1);",
          "vw = vo*vo*(3 - 2*vo);",
          "ct = 1 - exp(-twopi*(900 + 4000*brn)/samplerate);",
          "nyq = 0.45*samplerate;",
          "fmi = 0.4 + 0.9*brn;",
          "e1 = clamp(in1, 0, 1);",
          "e2 = clamp(in2, 0, 1);",
          "e3 = clamp(in3, 0, 1);"]
    for i in range(1, 5):
        v = VOICE_NAMES[i - 1]
        d = DETUNE[i - 1]
        L += ["",
              f"// voice {i} ({v})",
              f"fn{i} = fq{i} + (mtof(n{i}) - fq{i})*glide;",
              f"fq{i} = fn{i};",
              f"vq{i} = fract(lv{i} + {num(VIB_RATE[i-1])}/samplerate);",
              f"lv{i} = vq{i};",
              f"fv{i} = fn{i}*(1 + {num(VIB_DEPTH)}*sin(twopi*vq{i}));",
              f"ia{i} = fv{i}*{num(1 + d)}/samplerate;",
              f"ib{i} = fv{i}*{num(1 - d)}/samplerate;",
              f"qa{i} = fract(pa{i} + ia{i});",
              f"pa{i} = qa{i};",
              f"qb{i} = fract(pb{i} + ib{i});",
              f"pb{i} = qb{i};",
              f"ta{i} = qa{i}/ia{i};",
              f"ua{i} = (qa{i} - 1)/ia{i};",
              f"ba{i} = (qa{i} < ia{i}) ? (ta{i} + ta{i} - ta{i}*ta{i} - 1) : ((qa{i} > 1 - ia{i}) ? (ua{i}*ua{i} + ua{i} + ua{i} + 1) : 0);",
              f"tb{i} = qb{i}/ib{i};",
              f"ub{i} = (qb{i} - 1)/ib{i};",
              f"bb{i} = (qb{i} < ib{i}) ? (tb{i} + tb{i} - tb{i}*tb{i} - 1) : ((qb{i} > 1 - ib{i}) ? (ub{i}*ub{i} + ub{i} + ub{i} + 1) : 0);",
              f"xs{i} = 0.5*((2*qa{i} - 1 - ba{i}) + (2*qb{i} - 1 - bb{i}));",
              f"tn{i} = tl{i} + (xs{i} - tl{i})*ct;",
              f"tl{i} = tn{i};",
              f"ex{i} = tn{i} + {num(BREATH)}*noise();"]
        fo, fa = FORMANTS[v]["o"], FORMANTS[v]["a"]
        for k in range(1, 4):
            Fo, Fa = fo[0][k - 1], fa[0][k - 1]
            Bo, Ba = fo[1][k - 1], fa[1][k - 1]
            Go, Ga = fo[2][k - 1], fa[2][k - 1]
            s = f"{i}{k}"
            L += [f"ff{s} = {affine(Fo, Fa, 'vw')};",
                  f"bw{s} = max({affine(Bo, Ba, 'vw')}, 0.45*fn{i});",
                  f"gl{s} = dbtoa({affine(Go, Ga, 'vw')});",
                  f"gg{s} = tan(pi*min(ff{s}, nyq)/samplerate);",
                  f"kq{s} = bw{s}/ff{s};",
                  f"c1{s} = 1/(1 + gg{s}*(gg{s} + kq{s}));",
                  f"c2{s} = gg{s}*c1{s};",
                  f"c3{s} = gg{s}*c2{s};",
                  f"u3{s} = ex{i} - fsb{s};",
                  f"u1{s} = c1{s}*fsa{s} + c2{s}*u3{s};",
                  f"u2{s} = fsb{s} + c2{s}*fsa{s} + c3{s}*u3{s};",
                  f"fsa{s} = 2*u1{s} - fsa{s};",
                  f"fsb{s} = 2*u2{s} - fsb{s};"]
        L += [f"yv{i} = " + " + ".join(f"gl{i}{k}*kq{i}{k}*u1{i}{k}" for k in range(1, 4)) + ";",
              f"out{i} = yv{i}*e{VOICE_ENV[i-1]}*{num(VOICE_LEVEL[i-1])};"]
    for j in range(1, 5):
        L += ["",
              f"// electronic partial {j} (follows voice {SHIM_SRC[j-1]} + {SHIM_OFFSET[j-1]} semitones)",
              f"hn{j} = hf{j} + (mtof(n{SHIM_SRC[j-1]} + {SHIM_OFFSET[j-1]}) - hf{j})*gsh;",
              f"hf{j} = hn{j};",
              f"hc{j} = fract(hp{j} + hn{j}/samplerate);",
              f"hp{j} = hc{j};",
              f"hq{j} = fract(hm{j} + {num(SHIM_RATIO)}*hn{j}/samplerate);",
              f"hm{j} = hq{j};",
              f"hr{j} = fract(ht{j} + {num(SHIM_TREM[j-1])}/samplerate);",
              f"ht{j} = hr{j};",
              f"out{4 + j} = sin(twopi*hc{j} + fmi*sin(twopi*hq{j}))*(0.6 + 0.4*sin(twopi*hr{j}))*e3*{num(SHIM_LEVEL)};"]
    return "\n".join(L) + "\n"


# ------------------------------------------------------------------ gen~ 2: HOA encoder + diffuse field
NSRC = 8
NFDN = len(FDN_LEN)                              # 16 lines -> 16 ambiX channels (constants in hoa_math.py)


def gen_encoder():
    L = ["// HOA ENCODER  3rd order, ambiX (ACN channel order, SN3D normalisation), 16 channels, 8 point sources.",
         "// out1..16 = ambiX to the 16-ch recorder; out17..32 = the same ambiX to the binaural decoder.",
         "// in1..in8 = sources (choir S A T B, electronic partials 1-4).",
         "// Params sx1..sz8 = unit direction vector of each source (x = front, y = left, z = up), computed by",
         "// gesture_mapping.js from the free hand and the current texture. Vectors are smoothed (6 Hz) and",
         "// re-normalised, so a source never jumps at +-180 deg. Param diffuse (0..1) = diffuse-field send.",
         "// Diffuse field: 16-line Hadamard feedback delay network; line k feeds ambiX channel ACN k-1 directly,",
         "// scaled by the SN3D diffuse-field weight 1/sqrt(2n+1) -> isotropic up to 3rd order (see hoa_math.py).",
         ""]
    for i in range(1, NSRC + 1):
        L.append(f"Param sx{i}(1); Param sy{i}(0); Param sz{i}(0);")
    L.append("Param diffuse(0.2);")
    for i in range(1, NSRC + 1):
        L.append(f"History vx{i}(1); History vy{i}(0); History vz{i}(0);")
    L.append("History dfs(0.2);")
    for j in range(1, NFDN + 1):
        L.append(f"History dmp{j}(0);")
    for j in range(1, NFDN + 1):
        L.append(f"Delay fdn{j}(32768);")
    L += ["",
          "ks = 1 - exp(-twopi*6/samplerate);",
          "kr = 1 - exp(-twopi*3/samplerate);",
          "dfn = dfs + (clamp(diffuse, 0, 1) - dfs)*kr;",
          "dfs = dfn;"]
    for i in range(1, NSRC + 1):
        L += ["",
              f"// source {i} direction",
              f"nx{i} = vx{i} + (sx{i} - vx{i})*ks;",
              f"ny{i} = vy{i} + (sy{i} - vy{i})*ks;",
              f"nz{i} = vz{i} + (sz{i} - vz{i})*ks;",
              f"vx{i} = nx{i};", f"vy{i} = ny{i};", f"vz{i} = nz{i};",
              f"nr{i} = 1/max(sqrt(nx{i}*nx{i} + ny{i}*ny{i} + nz{i}*nz{i}), 0.000001);",
              f"x{i} = nx{i}*nr{i};", f"y{i} = ny{i}*nr{i};", f"z{i} = nz{i}*nr{i};"]
        ex = sh_exprs(f"x{i}", f"y{i}", f"z{i}")
        for k in range(1, 16):
            L.append(f"h{k}v{i} = {ex[k]};")
    H = hadamard(NFDN)
    srcsum = " + ".join(f"in{i}" for i in range(1, NSRC + 1))
    L += ["", f"// feedback delay network ({NFDN}x{NFDN} Hadamard / {num(math.sqrt(NFDN))}, one-pole damping, alternating injection)",
          f"rin = ({srcsum})*dfn*0.5;",
          f"kd = 1 - exp(-twopi*{num(FDN_DAMP_HZ)}/samplerate);"]
    for j in range(1, NFDN + 1):
        L.append(f"r{j} = fdn{j}.read({num(FDN_LEN[j-1])}*samplerate);")
        L.append(f"dn{j} = dmp{j} + (r{j} - dmp{j})*kd;")
        L.append(f"dmp{j} = dn{j};")
    for j in range(NFDN):
        terms = " ".join(("+ " if H[j][m] > 0 else "- ") + f"dn{m+1}" for m in range(NFDN))
        if terms.startswith("+ "):
            terms = terms[2:]
        L.append(f"mx{j+1} = {num(1 / math.sqrt(NFDN))}*({terms});")
    for j, g in enumerate(fdn_gains(FDN_LEN), 1):
        L.append(f"fdn{j}.write({'rin' if FDN_SIGN[j-1] > 0 else '0 - rin'} + {num(g)}*mx{j});")
    L += ["", "// ambiX outputs: dry sources + diffuse field (WET_GAIN / sqrt(2n+1) per channel)"]
    for k in range(16):
        dry = " + ".join(f"in{i}" if k == 0 else f"in{i}*h{k}v{i}" for i in range(1, NSRC + 1))
        L.append(f"amb{k+1} = {dry}{signed(WET_GAIN * DIFFUSE_W[k], f'dn{k+1}')};")
    L += [f"out{k+1} = amb{k+1};" for k in range(16)]
    L += [f"out{k+17} = amb{k+1};" for k in range(16)]
    return "\n".join(L) + "\n"


# ------------------------------------------------------------------ gen~ 3: binaural decoder (same as demo v1)
XOVER = 1500.0
SHELF_FC = 3000.0


def gen_decoder():
    D = decoder_matrix(MAXRE)
    tau0 = HEAD_A / SOUND_C
    L = ["// BINAURAL DECODER  ambiX order 3 (16 inputs) -> headphones (2 outputs).",
         "// 1) max-rE quadrature decoder onto a 26-point Lebedev virtual loudspeaker array (exact to order 3).",
         "// 2) each virtual speaker -> spherical-head model (Brown & Duda 1998): interaural delay below 1.5 kHz,",
         "//    time-aligned above (avoids comb filtering), first-order head-shadow filter per ear,",
         "//    plus a gentle direction-dependent shelf (brighter above, duller behind).",
         "// Coefficients below are generated (see README). Head radius 8.75 cm, c = 343 m/s.",
         ""]
    for s in range(len(SPEAKERS)):
        L.append(f"History lps{s}(0); History lfl{s}(0); History lfr{s}(0); History lfc{s}(0);")
        L.append(f"History xl{s}(0); History yl{s}(0); History xr{s}(0); History yr{s}(0);")
    for s in range(len(SPEAKERS)):
        L.append(f"Delay sd{s}(256);")
    L += ["",
          f"cs = 1 - exp(-twopi*{num(SHELF_FC)}/samplerate);",
          f"cx = 1 - exp(-twopi*{num(XOVER)}/samplerate);",
          f"kk = samplerate/{num(OMEGA0)};",
          "iv = 1/(1 + kk);",
          "hsa = (1 - kk)*iv;",
          f"tc = {num(tau0)}*samplerate + 1;",
          "accl = 0;",
          "accr = 0;"]
    for s, (p, w) in enumerate(SPEAKERS):
        terms = [(D[s][k], f"in{k+1}") for k in range(NCH) if abs(D[s][k]) > 1e-9]
        tl, al = ear_params(p, +1)
        tr, ar = ear_params(p, -1)
        G = 10 ** (shelf_gain_db(p) / 20)
        L += ["", f"// virtual speaker {s}: ({p[0]:.3f}, {p[1]:.3f}, {p[2]:.3f})",
              f"sp{s} = {lincomb(terms)};"]
        if abs(G - 1) > 1e-6:
            L += [f"ls{s} = lps{s} + (sp{s} - lps{s})*cs;", f"lps{s} = ls{s};",
                  f"se{s} = sp{s}{signed(G - 1, f'(sp{s} - ls{s})')};"]
        else:
            L += [f"se{s} = sp{s};"]
        L += [f"dl{s} = sd{s}.read({num(tl)}*samplerate + 1);",
              f"dr{s} = sd{s}.read({num(tr)}*samplerate + 1);",
              f"dc{s} = sd{s}.read(tc);",
              f"sd{s}.write(se{s});",
              f"fl{s} = lfl{s} + (dl{s} - lfl{s})*cx;", f"lfl{s} = fl{s};",
              f"fr{s} = lfr{s} + (dr{s} - lfr{s})*cx;", f"lfr{s} = fr{s};",
              f"fc{s} = lfc{s} + (dc{s} - lfc{s})*cx;", f"lfc{s} = fc{s};",
              f"el{s} = fl{s} + dc{s} - fc{s};",
              f"er{s} = fr{s} + dc{s} - fc{s};",
              f"ol{s} = ((1 + {num(al)}*kk)*el{s} + (1 - {num(al)}*kk)*xl{s})*iv - hsa*yl{s};",
              f"xl{s} = el{s};", f"yl{s} = ol{s};",
              f"orr{s} = ((1 + {num(ar)}*kk)*er{s} + (1 - {num(ar)}*kk)*xr{s})*iv - hsa*yr{s};",
              f"xr{s} = er{s};", f"yr{s} = orr{s};",
              f"accl = accl + ol{s};",
              f"accr = accr + orr{s};"]
    L += ["", "out1 = accl;", "out2 = accr;"]
    return "\n".join(L) + "\n"


# ------------------------------------------------------------------ patch builder
APPVERSION = {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1}
BG = [0.11, 0.12, 0.15, 1.0]
PANEL = [0.16, 0.18, 0.22, 1.0]
PANEL_BORDER = [0.30, 0.34, 0.42, 1.0]
FG = [0.93, 0.95, 0.97, 1.0]
DIM = [0.62, 0.67, 0.74, 1.0]
ACCENT = [0.33, 0.78, 0.72, 1.0]
BTN = [0.22, 0.25, 0.31, 1.0]


class Patch:
    def __init__(self):
        self.boxes, self.lines, self.n = [], [], 0

    def box(self, maxclass="newobj", text=None, rect=(0, 0, 100, 22), ins=1, outs=0, otypes=None, pres=None, **kw):
        self.n += 1
        bid = f"obj-{self.n}"
        b = {"id": bid, "maxclass": maxclass, "numinlets": ins, "numoutlets": outs,
             "patching_rect": [float(v) for v in rect]}
        if outs:
            b["outlettype"] = otypes if otypes else [""] * outs
        if text is not None:
            b["text"] = text
        if pres is not None:
            b["presentation"] = 1
            b["presentation_rect"] = [float(v) for v in pres]
        b.update(kw)
        self.boxes.append({"box": b})
        return bid

    def obj(self, text, x, y, w=None, ins=1, outs=1, otypes=None, **kw):
        w = w or max(40, 7 * len(text) + 16)
        return self.box("newobj", text, (x, y, w, 22), ins, outs, otypes, **kw)

    def msg(self, text, x, y, w=None, **kw):
        w = w or max(36, 7 * len(text) + 16)
        return self.box("message", text, (x, y, w, 22), 2, 1, [""], **kw)

    def comment(self, text, x, y, w, h=20, pres=None, size=12.0, color=FG, bold=False, **kw):
        extra = {"fontsize": size, "textcolor": color}
        if bold:
            extra["fontface"] = 1
        if "\n" in text:
            extra["linecount"] = text.count("\n") + 1
        extra.update(kw)
        return self.box("comment", text, (x, y, w, h), 1, 0, pres=pres, **extra)

    def connect(self, src, so, dst, di, mid=None):
        pl = {"source": [src, so], "destination": [dst, di]}
        if mid:
            pl["midpoints"] = [float(v) for v in mid]
        self.lines.append({"patchline": pl})

    def gen(self, code, nin, nout, x, y, w):
        sub = Patch()
        ins = [sub.box("newobj", f"in {k}", (20 + 60 * (k - 1), 20, 40, 22), 0, 1) for k in range(1, nin + 1)]
        cb = sub.box("codebox", None, (20, 70, 900, 600), nin, nout, [""] * nout,
                     code=code, fontface=0, fontname="<Monospaced>", fontsize=12.0)
        outs = [sub.box("newobj", f"out {k}", (20 + 60 * (k - 1), 700, 45, 22), 1, 0) for k in range(1, nout + 1)]
        for k, b in enumerate(ins):
            sub.connect(b, 0, cb, k)
        for k, b in enumerate(outs):
            sub.connect(cb, k, b, 0)
        patcher = {"fileversion": 1, "appversion": APPVERSION, "classnamespace": "dsp.gen",
                   "rect": [80.0, 80.0, 980.0, 780.0], "gridsize": [15.0, 15.0],
                   "boxes": sub.boxes, "lines": sub.lines}
        return self.box("newobj", "gen~", (x, y, w, 22), nin, nout, ["signal"] * nout, patcher=patcher)

    def panel(self, pres, n):
        return self.box("panel", None, (2000 + 30 * n, 20, 20, 20), 1, 0, pres=pres,
                        bgcolor=PANEL, border=1, bordercolor=PANEL_BORDER, rounded=8, mode=0, background=1)

    def textbutton(self, text, rect, pres, size=13.0):
        return self.box("textbutton", text, rect, 1, 3, ["", "", "int"], pres=pres,
                        bgcolor=BTN, bgoveroncolor=ACCENT, bgovercolor=[0.28, 0.32, 0.40, 1.0],
                        textcolor=FG, rounded=6.0, fontsize=size, fontface=1, parameter_enable=0)

    def slider(self, rect, pres, size, **kw):
        return self.box("slider", None, rect, 1, 1, [""], pres=pres, floatoutput=1, size=float(size),
                        orientation=1, bgcolor=[0.07, 0.08, 0.10, 1.0], knobcolor=ACCENT,
                        elementcolor=[0.40, 0.45, 0.52, 1.0], parameter_enable=0, **kw)

    def tab(self, tabs, rect, pres):
        return self.box("tab", None, rect, 1, 3, ["int", "", ""], pres=pres, tabs=tabs,
                        bgcolor=PANEL, tabcolor=BTN, htabcolor=ACCENT, textcolor=FG, htextcolor=BG,
                        hovertabcolor=[0.28, 0.32, 0.40, 1.0], hovertextcolor=FG,
                        rounded=6.0, fontsize=12.0, fontface=1, spacing_x=6.0, parameter_enable=0)


def build():
    P = Patch()
    # ---------------- presentation chrome ----------------
    P.panel((690, 64, 400, 92), 0)
    P.panel((690, 164, 400, 112), 1)
    P.panel((690, 284, 400, 112), 2)
    P.panel((690, 404, 400, 106), 3)
    P.panel((690, 518, 400, 46), 4)

    P.comment("The Conductor’s Space  ·  bimanual conducting  →  3rd-order Ambisonics  →  binaural",
              20, 10, 1080, 28, pres=(16, 10, 1080, 28), size=19.0, bold=True)
    P.comment("Baton hand = accent, dynamics, phrase release   ·   free hand = direction, elevation, width / diffuse   ·   "
              "two sensors only   ·   Max 9, no external packages   ·   Linsen Xu",
              20, 38, 1080, 20, pres=(16, 38, 1080, 20), size=11.5, color=DIM)

    # Patching view: signal flows top to bottom in one column starting at X. Inputs reach the mapping
    # through [s cs.gesture]; display data reaches the jsui through [s cs.view].
    X = 160

    # ---------------- 1 input ----------------
    P.comment("1 · INPUT  (simulated IMUs via Node, real ESP32 IMUs via OSC/UDP :8000, or mouse + keys)",
              20, 72, 680, 20, color=ACCENT, bold=True)
    udp = P.obj("udpreceive 8000", 20, 100, 120, ins=1, outs=1)
    remote = P.obj("route /demo/dsp /demo/record /demo/play /demo/stop /demo/volume /demo/condition /demo/render3",
                   20, 135, 660, ins=2, outs=8)
    P.comment("remote control:  /demo/dsp 0|1   /demo/record 0|1   /demo/play   /demo/stop\n"
              "/demo/volume 0..1   /demo/condition gesture|static|preprog   /demo/render3",
              700, 100, 420, 32, color=DIM, size=11.0)
    ox = [20 + 9.5 + k * (660 - 19) / 7 for k in range(8)]           # route outlet x positions
    dsp_sel = P.obj("sel 0 1", 20, 180, 60, ins=3, outs=3, otypes=["bang", "bang", ""])
    m_dsp_off = P.msg("; dsp stop", 20, 215, 82)
    m_dsp_on = P.msg("; dsp start", 112, 215)
    s_rec = P.obj("s cs.rec", ox[1] - 9.5, 180, 72, outs=0)
    s_play = P.obj("s cs.play", ox[2] - 9.5, 180, 79, outs=0)
    s_stop = P.obj("s cs.stop", ox[3] - 9.5, 180, 79, outs=0)
    s_vol = P.obj("s cs.vol", ox[4] - 9.5, 180, 72, outs=0)
    s_cond_osc = P.obj("s cs.cond", ox[5] - 9.5, 180, 79, outs=0)
    s_r3 = P.obj("s cs.render3", ox[6] - 9.5, 180, 100, outs=0)
    s_g_osc = P.obj("s cs.gesture", ox[7] - 9.5, 215, 100, outs=0)
    P.connect(udp, 0, remote, 0)
    P.connect(remote, 0, dsp_sel, 0)
    P.connect(dsp_sel, 0, m_dsp_off, 0)
    P.connect(dsp_sel, 1, m_dsp_on, 0)
    for k, dst in enumerate((s_rec, s_play, s_stop, s_vol, s_cond_osc, s_r3, s_g_osc), 1):
        P.connect(remote, k, dst, 0)

    # 1b  simulator (Node for Max): sends the same OSC messages as the ESP32 IMUs
    tb_play = P.textbutton("▶  Play the demo  (71 s)", (20, 260, 200, 30), (702, 190, 214, 30))
    r_play = P.obj("r cs.play", 230, 266, 79)
    tb_stop = P.textbutton("■  Stop", (330, 260, 80, 30), (924, 190, 154, 30))
    r_stop = P.obj("r cs.stop", 420, 266, 79)
    tb_r3 = P.textbutton("Render all three  →  recordings/", (510, 260, 230, 30), (702, 352, 214, 30), size=12.0)
    r_r3 = P.obj("r cs.render3", 750, 266, 93)
    m_play = P.msg("play", 20, 305)
    m_stop = P.msg("stop", 330, 305)
    m_r3 = P.msg("render3", 510, 305)
    node = P.box("newobj", "node.script simulator.js @autostart 1", (20, 345, 250, 22), 1, 2, ["", ""],
                 saved_object_attributes={"autostart": 1, "defer": 0, "watch": 0, "node": "", "npm": ""})
    s_v_node = P.obj("s cs.view", 20, 385, 72, outs=0)
    for a_, b_ in ((tb_play, m_play), (r_play, m_play), (tb_stop, m_stop), (r_stop, m_stop),
                   (tb_r3, m_r3), (r_r3, m_r3), (m_play, node), (m_stop, node), (m_r3, node), (node, s_v_node)):
        P.connect(a_, 0, b_, 0)

    # 1c  keyboard (SPACE = beat, R = release, 1/2/3 = condition), calibration and manual controls
    key = P.obj("key", 20, 430, 40, ins=0, outs=4, otypes=["int", "int", "int", "int"])
    ksel = P.obj("sel 32 114 49 50 51", 20, 465, 150, ins=2, outs=6, otypes=["bang"] * 5 + [""])
    kx = [20 + 9.5 + k * (150 - 19) / 5 for k in range(6)]
    m_tap = P.msg("tap", 20, 500)
    m_rel = P.msg("release", 70, 500)
    m_k1 = P.msg("gesture", 20, 535)
    m_k2 = P.msg("static", 85, 535)
    m_k3 = P.msg("preprog", 140, 535)
    tb_cal = P.textbutton("Calibrate front", (200, 430, 130, 26), (702, 230, 130, 26), size=12.0)
    m_cal = P.msg("calibrate", 200, 500)
    lm_width = P.obj("loadmess set 0.1", 360, 430, 120)
    lm_energy = P.obj("loadmess set 0.6", 530, 430, 120)
    s_width = P.slider((360, 465, 150, 18), (790, 458, 288, 16), 1.0)
    s_energy = P.slider((530, 465, 150, 18), (790, 482, 288, 16), 1.0)
    p_width = P.obj("prepend manual_width", 360, 500, 150)
    p_energy = P.obj("prepend manual_energy", 530, 500, 150)
    s_g_ui = P.obj("s cs.gesture", 200, 570, 100, outs=0)
    s_cond_key = P.obj("s cs.cond", 20, 570, 72, outs=0)
    P.connect(key, 0, ksel, 0)
    for k, m in enumerate((m_tap, m_rel, m_k1, m_k2, m_k3)):
        P.connect(ksel, k, m, 0)
    P.connect(tb_cal, 0, m_cal, 0)
    for lm, sl, pp in ((lm_width, s_width, p_width), (lm_energy, s_energy, p_energy)):
        P.connect(lm, 0, sl, 0)
        P.connect(sl, 0, pp, 0)
    for src in (m_tap, m_rel, m_cal, p_width, p_energy):
        P.connect(src, 0, s_g_ui, 0)
    for src in (m_k1, m_k2, m_k3):
        P.connect(src, 0, s_cond_key, 0)

    # 1d  spatial condition (listening study): tab -> s cs.cond; r cs.cond -> mapping, recorder, tab display
    ctab = P.tab(["Gesture", "Static", "Pre-programmed"], (700, 430, 300, 24), (702, 314, 376, 26))
    tsel = P.obj("sel 0 1 2", 700, 465, 70, ins=4, outs=4, otypes=["bang", "bang", "bang", ""])
    m_c1 = P.msg("gesture", 700, 500)
    m_c2 = P.msg("static", 765, 500)
    m_c3 = P.msg("preprog", 820, 500)
    s_cond_tab = P.obj("s cs.cond", 700, 535, 72, outs=0)
    r_cond = P.obj("r cs.cond", 900, 430, 72)
    lm_cond = P.obj("loadmess gesture", 990, 430, 120)
    p_cond = P.obj("prepend condition", 900, 465, 120)
    s_g_cond = P.obj("s cs.gesture", 900, 500, 100, outs=0)
    s_recc = P.obj("s cs.reccond", 1010, 500, 93, outs=0)
    csel = P.obj("sel gesture static preprog", 900, 535, 180, ins=4, outs=4, otypes=["bang", "bang", "bang", ""])
    m_s0 = P.msg("set 0", 900, 570)
    m_s1 = P.msg("set 1", 950, 570)
    m_s2 = P.msg("set 2", 1000, 570)
    P.connect(ctab, 0, tsel, 0)
    for k, m in enumerate((m_c1, m_c2, m_c3)):
        P.connect(tsel, k, m, 0)
        P.connect(m, 0, s_cond_tab, 0)
    P.connect(r_cond, 0, p_cond, 0)
    P.connect(lm_cond, 0, s_cond_tab, 0)                 # at load: the condition goes round like a click
    P.connect(p_cond, 0, s_g_cond, 0)
    P.connect(p_cond, 0, s_recc, 0)
    P.connect(r_cond, 0, csel, 0)
    for k, m in enumerate((m_s0, m_s1, m_s2)):
        P.connect(csel, k, m, 0)
        P.connect(m, 0, ctab, 0)

    # 1e  conductor view (jsui): shows the state, mouse drag = free hand
    r_view = P.obj("r cs.view", 1150, 72, 72)
    view = P.box("jsui", None, (1150, 100, 660, 500), 1, 1, [""], pres=(16, 64, 660, 500),
                 filename="conductor_view.js", border=0, parameter_enable=0)
    s_g_view = P.obj("s cs.gesture", 1150, 620, 100, outs=0)
    P.connect(r_view, 0, view, 0)
    P.connect(view, 0, s_g_view, 0)

    # ---------------- 2 mapping ----------------
    P.comment("2 · BIMANUAL MAPPING  baton = ictus, energy, motion, release  ·  free hand = azimuth, elevation, "
              "width/diffuse  ·  texture layout  ·  condition  ·  trajectory log",
              20, 620, 1100, 20, color=ACCENT, bold=True)
    r_g = P.obj("r cs.gesture", X, 650, 100)
    mapping = P.obj("js gesture_mapping.js", X, 685, 600, ins=1, outs=4,
                    saved_object_attributes={"filename": "gesture_mapping.js", "parameter_enable": 0})
    mo = [X + 9.5 + k * (600 - 19) / 3 for k in range(4)]            # mapping outlet x positions
    s_v_map = P.obj("s cs.view", mo[3] - 9.5, 725, 72, outs=0)
    P.connect(r_g, 0, mapping, 0)
    P.connect(mapping, 3, s_v_map, 0)

    # ---------------- 3 score + sources ----------------
    P.comment("3 · SCORE + SOURCES  each ictus plays the next chord; the score sets the texture,\n"
              "which choir sings (dialogue) and the electronic layer; energy opens the vowel",
              720, 800, 560, 34, color=ACCENT, bold=True)
    lb = P.obj("loadbang", 20, 760, 70, outs=1, otypes=["bang"])
    m_reset = P.msg("reset", 20, 790)
    score = P.obj("js score.js", X, 800, 470, ins=1, outs=6,
                  saved_object_attributes={"filename": "score.js", "parameter_enable": 0})
    so = [X + 9.5 + k * (470 - 19) / 5 for k in range(6)]             # score outlet x positions
    env1 = P.obj("line~", so[1] - 9.5, 840, 50, ins=2, outs=2, otypes=["signal", "bang"])
    env2 = P.obj("line~", so[2] - 9.5, 840, 50, ins=2, outs=2, otypes=["signal", "bang"])
    env3 = P.obj("line~", so[3] - 9.5, 840, 50, ins=2, outs=2, otypes=["signal", "bang"])
    s_v_score = P.obj("s cs.view", so[4] - 9.5, 840, 72, outs=0)
    s_g_score = P.obj("s cs.gesture", so[5] - 9.5, 870, 100, outs=0)
    ens = P.gen(gen_ensemble(), 3, 8, X, 910, 300)
    P.comment("gen~ sources: 4 formant voices (choir I = S A, choir II = T B) + 4 FM partials (electronics)",
              480, 910, 600, 20, color=DIM)
    P.connect(lb, 0, m_reset, 0)
    P.connect(m_reset, 0, score, 0)
    P.connect(mapping, 0, score, 0)
    P.connect(score, 0, ens, 0, mid=(so[0], 885, X + 9.5, 885))
    P.connect(score, 1, env1, 0)
    P.connect(score, 2, env2, 0)
    P.connect(score, 3, env3, 0)
    P.connect(score, 4, s_v_score, 0)
    P.connect(score, 5, s_g_score, 0)
    ei = [X + 9.5 + k * (300 - 19) / 2 for k in range(3)]             # gen~ ensemble inlet x positions
    P.connect(env1, 0, ens, 0, mid=(so[1], 875, ei[0], 875))
    P.connect(env2, 0, ens, 1, mid=(so[2], 880, ei[1], 880))
    P.connect(env3, 0, ens, 2, mid=(so[3], 890, ei[2], 890))
    P.connect(mapping, 2, ens, 0, mid=(mo[2], 760, 700, 760, 700, 895, X + 9.5, 895))   # energy -> bright

    # ---------------- 4 encoder ----------------
    P.comment("4 · HOA ENCODER  8 sources → ambiX order 3 (ACN/SN3D, 16 ch) + 16-line FDN isotropic diffuse field",
              660, 975, 640, 20, color=ACCENT, bold=True)
    enc = P.gen(gen_encoder(), NSRC, 32, X, 975, 480)
    for k in range(NSRC):
        P.connect(ens, k, enc, k)
    P.connect(mapping, 1, enc, 0, mid=(mo[1], 715, 145, 715, 145, 960, X + 9.5, 960))   # source vectors, diffuse

    # ---------------- 5 record ambiX + decoder ----------------
    step = (480 - 19) / 31                                             # encoder outlet spacing
    sf16 = P.obj("sfrecord~ 16", X, 1035, 19 + 15 * step, ins=16, outs=1, otypes=["signal"])
    dec = P.gen(gen_decoder(), 16, 2, X + 16 * step, 1070, 19 + 15 * step)
    for k in range(16):
        P.connect(enc, k, sf16, k)
        P.connect(enc, 16 + k, dec, k)
    P.comment("16-ch ambiX recording (decode later on\nany loudspeaker array, e.g. IEM Plug-in Suite)",
              X, 1065, 230, 34, color=DIM, size=11.0)
    P.comment("5 · BINAURAL DECODER  26-point Lebedev virtual array (max-rE) → spherical-head ITD + head shadow",
              660, 1072, 640, 20, color=ACCENT, bold=True)

    # ---------------- 6 output ----------------
    dx = X + 16 * step
    dw = 19 + 15 * step
    P.comment("6 · OUTPUT  recordings are taken before the monitor volume", 740, 1105, 420, 20, color=ACCENT, bold=True)
    clip_l = P.obj("clip~ -1. 1.", dx, 1130, 90, ins=3, outs=1, otypes=["signal"])
    clip_r = P.obj("clip~ -1. 1.", dx + dw - 19, 1130, 90, ins=3, outs=1, otypes=["signal"])
    P.connect(dec, 0, clip_l, 0)
    P.connect(dec, 1, clip_r, 0)
    sf2 = P.obj("sfrecord~ 2", dx, 1180, dw, ins=2, outs=1, otypes=["signal"])
    P.connect(clip_l, 0, sf2, 0)
    P.connect(clip_r, 0, sf2, 1)
    r_vol = P.obj("r cs.vol", 740, 1135, 72)
    lm_vol = P.obj("loadmess 0.6", 840, 1135, 90)
    vol = P.slider((740, 1165, 140, 18), (756, 128, 290, 16), 1.0)
    sq = P.obj("expr $f1*$f1", 740, 1195, 90)
    m_ramp = P.msg("$1 40", 740, 1225)
    vline = P.obj("line~", 740, 1255, 50, ins=2, outs=2, otypes=["signal", "bang"])
    mul_l = P.obj("*~ 0.", X, 1300, 50, ins=2, outs=1, otypes=["signal"])
    mul_r = P.obj("*~ 0.", 700, 1300, 50, ins=2, outs=1, otypes=["signal"])
    for a_, b_ in ((r_vol, vol), (lm_vol, vol), (vol, sq), (sq, m_ramp), (m_ramp, vline)):
        P.connect(a_, 0, b_, 0)
    P.connect(vline, 0, mul_l, 1)
    P.connect(vline, 0, mul_r, 1)
    P.connect(clip_l, 0, mul_l, 0)
    P.connect(clip_r, 0, mul_r, 0)
    dac = P.box("ezdac~", None, (400, 1350, 45, 45), 2, 0, pres=(702, 90, 45, 45))
    meter_l = P.box("meter~", None, (300, 1350, 12, 60), 1, 1, ["float"], pres=(1058, 86, 10, 64))
    meter_r = P.box("meter~", None, (540, 1350, 12, 60), 1, 1, ["float"], pres=(1072, 86, 10, 64))
    P.connect(mul_l, 0, dac, 0)
    P.connect(mul_r, 0, dac, 1)
    P.connect(mul_l, 0, meter_l, 0)
    P.connect(mul_r, 0, meter_r, 0)

    # ---------------- record switch (left gutter) ----------------
    r_rec = P.obj("r cs.rec", 20, 885, 72)
    rec_t = P.box("toggle", None, (20, 920, 24, 24), 1, 1, ["int"], pres=(800, 528, 26, 26),
                  bgcolor=[0.07, 0.08, 0.10, 1.0], checkedcolor=[0.95, 0.30, 0.30, 1.0], parameter_enable=0)
    r_recc = P.obj("r cs.reccond", 60, 920, 86)
    recorder = P.obj("js recorder.js", 20, 985, 114, ins=1, outs=4,
                     saved_object_attributes={"filename": "recorder.js", "parameter_enable": 0})
    s_v_rec = P.obj("s cs.view", 20, 1060, 72, outs=0)
    s_g_rec = P.obj("s cs.gesture", 60, 1090, 100, outs=0)
    P.connect(r_rec, 0, rec_t, 0)
    P.connect(rec_t, 0, recorder, 0)
    P.connect(r_recc, 0, recorder, 0)
    P.connect(recorder, 0, sf2, 0, mid=(29.5, 1015, 10, 1015, 10, 1165, dx + 9.5, 1165))
    P.connect(recorder, 1, sf16, 0, mid=(29.5 + (114 - 19) / 3, 1025, X + 9.5, 1025))
    P.connect(recorder, 2, s_v_rec, 0)
    P.connect(recorder, 3, s_g_rec, 0)

    # ---------------- presentation labels ----------------
    P.comment("1  LISTEN", 2000, 100, 200, 20, pres=(702, 70, 200, 20), color=ACCENT, bold=True)
    P.comment("Click to turn audio on  ·  use headphones (binaural)", 2000, 145, 300, 20,
              pres=(756, 90, 300, 20), size=11.5)
    P.comment("monitor volume (recordings are taken before it)", 2000, 190, 300, 20,
              pres=(756, 108, 290, 20), size=10.5, color=DIM)
    P.comment("2  CONDUCT", 2000, 235, 200, 20, pres=(702, 170, 200, 20), color=ACCENT, bold=True)
    P.comment("Two simulated IMUs (baton hand, free hand) send OSC\nto :8000 — the same messages the ESP32 will send.",
              2000, 280, 320, 34, pres=(840, 228, 244, 40), size=10.5, color=DIM)
    P.comment("3  SPATIAL CONDITION  (listening study)", 2000, 325, 300, 20, pres=(702, 290, 380, 20),
              color=ACCENT, bold=True)
    P.comment("Same performance, three spatial\nversions: one take per condition.", 2000, 370, 240, 34,
              pres=(924, 350, 160, 34), size=10.5, color=DIM)
    P.comment("4  PLAY IT YOURSELF", 2000, 415, 200, 20, pres=(702, 410, 220, 20), color=ACCENT, bold=True)
    P.comment("Drag in the circle = free hand   ·   SPACE = baton beat   ·   R = release", 2000, 460, 420, 20,
              pres=(702, 432, 380, 20), size=11.0)
    P.comment("width", 2000, 505, 80, 20, pres=(702, 456, 80, 20), size=11.0, color=DIM)
    P.comment("beat energy", 2000, 550, 90, 20, pres=(702, 480, 90, 20), size=11.0, color=DIM)
    P.comment("5  RECORD", 2000, 595, 200, 20, pres=(702, 530, 200, 20), color=ACCENT, bold=True)
    P.comment("binaural + 16-ch ambiX + trajectory CSV", 2000, 640, 300, 20,
              pres=(834, 532, 250, 20), size=11.0)
    P.comment("OSC in:  /conductor/right/acc   /conductor/right/gyro   /conductor/left/euler   ·   "
              "HOA: 8 sources → ambiX O3 → 26 virtual speakers → spherical-head binaural",
              2000, 685, 900, 20, pres=(16, 572, 1074, 20), size=10.5, color=DIM)

    patcher = {
        "fileversion": 1, "appversion": APPVERSION, "classnamespace": "box",
        "rect": [60.0, 60.0, 1106.0, 604.0], "openinpresentation": 1,
        "bgcolor": BG, "editing_bgcolor": BG, "default_fontsize": 12.0, "gridsize": [15.0, 15.0],
        "autosave": 0, "boxes": P.boxes, "lines": P.lines,
        "description": "The Conductor's Space: bimanual conducting -> 3rd-order Ambisonics -> binaural (demo v2)",
    }
    return {"patcher": patcher}


if __name__ == "__main__":
    os.makedirs(os.path.join(OUT_DIR, "recordings"), exist_ok=True)
    d = build()
    out = os.path.join(OUT_DIR, PATCH_NAME)
    with open(out, "w", encoding="utf-8") as fh:
        json.dump(d, fh, indent=1, ensure_ascii=False)
    for name, fn in (("sources", gen_ensemble), ("encoder", gen_encoder), ("decoder", gen_decoder)):
        code = fn()
        with open(os.path.join(os.path.dirname(__file__), f"gen_{name}.genexpr"), "w") as fh:
            fh.write(code)
        print(f"{name:9s}: {code.count(chr(10))} lines")
    print("wrote", out, os.path.getsize(out), "bytes;", len(d["patcher"]["boxes"]), "boxes,", len(d["patcher"]["lines"]), "lines")
