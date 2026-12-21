"""Offline check of recorded takes (numpy only).

For each take it reads the 16-ch ambiX file, the binaural file and the trajectory CSV written by the patch,
and reports, per section of the score:
  - direction of the sound (first-order intensity vector of the ambiX recording: azimuth, elevation)
  - focus |r| (1 = one point source, about 0 = diffuse or spread all around)
  - level (dBFS) and interaural level difference of the binaural file
It then compares the three spatial conditions of one rendering:
  - are the musical events identical? (beat count, beat energies and beat times from the CSV logs)
  - how much does the sound move? (mean angular change of the direction per second)

Usage:  python3 tools/analyze_take.py                 (the newest gesture / static / preprog takes in recordings/)
        python3 tools/analyze_take.py <stamp_condition> ...
"""
import csv, glob, math, os, sys, wave
import numpy as np

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REC = os.path.join(HERE, "recordings")
SECTIONS = [("I    point", 0, 16), ("II   dialogue", 16, 40), ("II   stretto", 40, 48),
            ("III  vertical field", 48, 72), ("Coda point", 72, 77)]


def read_wav(path):
    with wave.open(path, "rb") as w:
        n, ch, sw, sr = w.getnframes(), w.getnchannels(), w.getsampwidth(), w.getframerate()
        raw = w.readframes(n)
    if sw == 3:
        b = np.frombuffer(raw, dtype=np.uint8).reshape(-1, 3)
        x = (b[:, 0].astype(np.int32) | (b[:, 1].astype(np.int32) << 8) | (b[:, 2].astype(np.int32) << 16))
        x = np.where(x >= 1 << 23, x - (1 << 24), x).astype(np.float64) / (1 << 23)
    elif sw == 2:
        x = np.frombuffer(raw, dtype="<i2").astype(np.float64) / 32768.0
    else:
        x = np.frombuffer(raw, dtype="<i4").astype(np.float64) / 2147483648.0
    return x.reshape(-1, ch), sr


def read_csv(path):
    with open(path, newline="") as fh:
        rows = list(csv.DictReader(fh))
    for r in rows:
        for k, v in r.items():
            if k != "condition":
                r[k] = float(v)
    return rows


def takes(prefixes=None):
    if prefixes:
        return [os.path.join(REC, p) for p in prefixes]
    found = {}
    for f in sorted(glob.glob(os.path.join(REC, "*_trajectory.csv"))):
        stem = f[: -len("_trajectory.csv")]
        cond = stem.rsplit("_", 1)[-1]
        found[cond] = stem                                    # the newest of each condition wins
    return [found[c] for c in ("gesture", "static", "preprog") if c in found]


def performance_rows(rows):
    """rows from the first beat of this take on (before it, the log still shows the previous take's last beat)."""
    for i, r in enumerate(rows):
        if r["beat_index"] == 0:
            return rows[i:]
    return rows


def section_times(rows):
    """time range (s) of each section from the beat index logged by the mapping."""
    out = {}
    rows = performance_rows(rows)
    for name, b0, b1 in SECTIONS:
        ts = [r["t_ms"] / 1000 for r in rows if b0 <= r["beat_index"] < b1]
        if ts:
            out[name] = (min(ts), max(ts))
    return out


def direction(amb, sr, t0, t1):
    a = amb[int(t0 * sr): int(t1 * sr)]
    W, Y, Z, X = a[:, 0], a[:, 1], a[:, 2], a[:, 3]
    E = np.mean(W * W) + 1e-20
    I = np.array([np.mean(W * X), np.mean(W * Y), np.mean(W * Z)]) / E
    az = math.degrees(math.atan2(I[1], I[0]))
    el = math.degrees(math.atan2(I[2], math.hypot(I[0], I[1])))
    return az, el, float(np.linalg.norm(I))


def windows_dir(amb, sr, t0, t1, win=0.25):
    out = []
    t = t0
    while t + win <= t1:
        out.append(direction(amb, sr, t, t + win))
        t += win
    return out


def movement(dirs, win=0.25):
    """mean angular change of the intensity direction, degrees per second (focused windows only)."""
    vecs = []
    for az, el, r in dirs:
        if r < 0.2:
            vecs.append(None)
            continue
        a, e = math.radians(az), math.radians(el)
        vecs.append(np.array([math.cos(e) * math.cos(a), math.cos(e) * math.sin(a), math.sin(e)]))
    ang = [math.degrees(math.acos(max(-1, min(1, float(np.dot(p, q))))))
           for p, q in zip(vecs, vecs[1:]) if p is not None and q is not None]
    return (sum(ang) / len(ang) / win) if ang else 0.0


def report(stem):
    cond = stem.rsplit("_", 1)[-1]
    amb, sr = read_wav(stem + "_ambiX_O3_ACN_SN3D.wav")
    bin_, _ = read_wav(stem + "_binaural.wav")
    rows = read_csv(stem + "_trajectory.csv")
    beats = [(r["t_ms"] / 1000, r["beat_energy"]) for r in performance_rows(rows) if r["beat"] > 0]
    secs = section_times(rows)
    print(f"\n=== {os.path.basename(stem)}   ({len(amb)/sr:.1f} s, {sr} Hz, {amb.shape[1]} ch;"
          f" {len(rows)} trajectory rows; {len(beats)} beats logged)")
    peak = 20 * math.log10(np.max(np.abs(bin_)) + 1e-12)
    print(f"    binaural peak {peak:.1f} dBFS")
    print(f"    {'section':20s} {'time (s)':>12s} {'azimuth':>8s} {'elev':>6s} {'|r|':>5s} {'level dB':>9s} {'ILD dB':>7s}"
          f" {'move °/s':>9s}")
    res = {}
    for name, (t0, t1) in secs.items():
        az, el, r = direction(amb, sr, t0, t1)
        seg = bin_[int(t0 * sr): int(t1 * sr)]
        lv = 10 * math.log10(np.mean(seg ** 2) + 1e-20)
        ild = 10 * math.log10((np.mean(seg[:, 0] ** 2) + 1e-20) / (np.mean(seg[:, 1] ** 2) + 1e-20))
        mv = movement(windows_dir(amb, sr, t0, t1))
        res[name] = (az, el, r, mv)
        print(f"    {name:20s} {t0:5.1f}–{t1:5.1f} {az:8.1f} {el:6.1f} {r:5.2f} {lv:9.1f} {ild:7.1f} {mv:9.1f}")
    return cond, rows, beats, amb, sr, res


def dialogue_check(rows, amb, sr):
    """In the dialogue bars (beats 16-39) choir I and choir II alternate bar by bar: report the direction per bar."""
    print("    dialogue, bar by bar (which choir sings -> measured azimuth):")
    out = []
    for bar in range(4, 10):                      # bars 5..10 = beat indices 16..39
        b0, b1 = 4 * bar, 4 * bar + 4
        ts = [r["t_ms"] / 1000 for r in performance_rows(rows) if b0 <= r["beat_index"] < b1]
        if not ts:
            continue
        az, el, r = direction(amb, sr, min(ts) + 0.15, max(ts))
        who = "choir I (S A)" if bar % 2 == 0 else "choir II (T B)"
        out.append(f"bar {bar+1}: {who} {az:+.0f}°")
    print("      " + " | ".join(out))


def compare(results):
    if len(results) < 2:
        return
    print("\n=== same performance across conditions? (from the trajectory logs)")
    ref = results[0]
    for other in results[1:]:
        b0, b1 = ref[2], other[2]
        n = min(len(b0), len(b1))
        dt = [abs((b0[i][0] - b0[0][0]) - (b1[i][0] - b1[0][0])) * 1000 for i in range(n)]
        de = [abs(b0[i][1] - b1[i][1]) for i in range(n)]
        print(f"    {ref[0]} vs {other[0]}: beats {len(b0)} / {len(b1)};"
              f" beat energies differ by at most {max(de):.3f};"
              f" beat times (from the first beat) differ by {sum(dt)/len(dt):.1f} ms on average, {max(dt):.0f} ms at most"
              f" (log resolution 20 ms)")
    print("\n=== how much does the sound move? (mean °/s per section)")
    names = [s[0] for s in SECTIONS]
    print("    " + "condition".ljust(10) + "".join(n.strip()[:12].rjust(14) for n in names))
    for cond, _, _, _, _, res in results:
        print("    " + cond.ljust(10) + "".join((f"{res[n][3]:.1f}" if n in res else "-").rjust(14) for n in names))


if __name__ == "__main__":
    stems = takes(sys.argv[1:])
    if not stems:
        sys.exit("no takes found in recordings/")
    results = []
    for s in stems:
        cond, rows, beats, amb, sr, res = report(s)
        if cond == "gesture":
            dialogue_check(rows, amb, sr)
        results.append((cond, rows, beats, amb, sr, res))
    compare(results)
