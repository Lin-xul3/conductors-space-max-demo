# The Conductor’s Space: Max demo (v2)

A software prototype (currently driven by simulated movement data) for my PhD proposal *The Conductor’s Space: Bimanual Gesture, Live Spatial Composition and Performance Practice* (December 2026). A trained conductor uses the two-handed craft of the podium to shape live three-dimensional sound.

- **Two sensors only**, one on each hand.
- **Baton hand: accent, dynamics, phrase release.** Each ictus plays the next chord. Beat energy sets the dynamics and opens the choir’s vowel from /o/ to /a/. The cut-off after a fermata sets the release: a sharp cut-off gives a short release, a gentle one a long fade.
- **Free hand: three spatial dimensions.** Direction (azimuth), elevation, and width. Opening the palm widens the image and raises the diffuse spread.
- **The form is spatial.** A short original study moves through three composed textures: one intimate point in front, a dialogue between two choirs, and an enveloping vertical field.
- **Three spatial conditions for the listening study.** The same performance can be rendered with *gesture*, *static* and *pre-programmed* spatialisation, so only the space differs.

Sound is encoded to **3rd-order Ambisonics** (ambiX: ACN / SN3D, 16 channels) and rendered **binaurally for headphones**. Every take is also saved as a 16-channel ambiX file for any loudspeaker array, plus a CSV of the spatial trajectory.

![Dialogue: choir II (T B) answers on the right while choir I (S A) waits on the left](assets/interface_dialogue.png)

![Vertical field: the free hand rises and opens; the voices stand at different heights and the electronic layer turns overhead](assets/interface_vertical_field.png)

**Listen (headphones):** [`assets/demo_take_binaural.m4a`](assets/demo_take_binaural.m4a). This is the 71-second scripted performance, recorded straight from the patch (gesture condition).
**Compare the conditions:** [`gesture`](assets/conditions/gesture_binaural.m4a) · [`static`](assets/conditions/static_binaural.m4a) · [`pre-programmed`](assets/conditions/preprog_binaural.m4a). Same performance, three spatial versions.

## What changed from demo v1

Demo v1 (December 2026) is [`bimanual-conducting-hoa-demo`](https://github.com/Lin-xul3/bimanual-conducting-hoa-demo). This version follows the revised proposal.

| | v1 | v2 (this demo) |
|---|---|---|
| Sensors | baton hand, free hand, torso | **baton hand and free hand only** |
| Baton hand | beat, energy, brightness; release when the beats stop | same, plus **phrase release**: the cut-off after a fermata sets the release time |
| Free hand | azimuth, elevation, width (the torso set the reverb) | **direction, elevation, width / diffuse spread** |
| Sound | four saw-wave voices | **choir with formant vowels** (S A T B) + **electronic layer** (four FM partials) |
| Music | an 8-bar chorale, played twice | a **20-bar study in D minor with a spatial form**: point → dialogue → vertical field → coda with fermata |
| Space | one ensemble moved around | **8 sources laid out by texture**; the layout morphs from one texture to the next |
| Evaluation | — | **gesture / static / pre-programmed** conditions, one-click rendering of all three, trajectory CSV, offline analysis |

## Run it

1. Open `conductors_space_demo.maxpat` in **Max 9** (Max 8.5+ should also work). It uses only built-in objects: `gen~`, `js`/`jsui` and Node for Max. **No external packages.**
2. Click the speaker icon to turn audio on. **Use headphones.**
3. Click **▶ Play the demo (71 s)**. A simulator sends the same OSC messages the wearable sensors will send.
4. Or play it yourself:
   - **Drag in the circle** to move the free hand (direction and elevation).
   - Use the **width** slider for the palm opening.
   - Press **SPACE** to beat and **R** to release.
   - Press **1 / 2 / 3** to switch condition.
5. Click the **record** toggle to save three files in `recordings/`: `<time>_<condition>_binaural.wav`, `…_ambiX_O3_ACN_SN3D.wav` and `…_trajectory.csv`.
6. **Render all three** plays the same simulated performance three times and records one take per condition. This takes about 4 minutes.
7. `python3 tools/analyze_take.py` checks the newest three takes offline (numpy only).

If Max’s audio preferences still name a device that is not connected (for example Bluetooth earphones), choose the current device under *Options → Audio Status* before turning audio on.

## The piece and its spatial form

The score is an original 20-bar study, one chord per beat. The **score** chooses the texture; the **free hand** shapes it.

| Bars | Texture | What happens | Free hand in the demo |
|---|---|---|---|
| 1–4 | **I · Point** | full choir, piano: one intimate source, close and in front | front, palm closed |
| 5–10 | **II · Dialogue** | choir I (S A) and choir II (T B) answer each other bar by bar | opens the palm (the choirs move apart) and turns the axis of the dialogue |
| 11–12 | **II · Stretto** | the answers come on every beat; the electronic layer enters | the dialogue swings faster |
| 13–18 | **III · Vertical field** | full choir and electronics, forte: the voices stand at different heights, the electronics turn overhead | the hand rises (60°) and opens fully, then turns the field behind the listener |
| 19–20 | **Coda · Point** | back to one source in front; the last chord (D major) is a fermata | front, palm closes; the baton holds, then cuts off |

## Signal flow

```
 IMUs (ESP32, planned) ─┐
 simulator.js (Node) ───┼─ OSC/UDP :8000 ─► gesture_mapping.js ─┬─► score.js ─► 3 × line~ (choir I, choir II, electronics)
 mouse + keys ──────────┘   (two hands)                          │                     │
                                                                 ├─► gen~ sources ◄────┘  4 formant voices + 4 FM partials
                                                                 │        │
                                                                 └─► gen~ HOA encoder (8 sources, O3, 16 ch) + 16-line FDN diffuse field
                                                                          │
                                                  ┌───────────────────────┴───────────────┐
                                         gen~ binaural decoder                    sfrecord~ 16 (ambiX)
                                   (26 virtual speakers + head model)
                                                  │
                                    ezdac~ (headphones) + sfrecord~ 2         + trajectory CSV (gesture_mapping.js)
```

## Mapping

- **Ictus detection** is the same as in v1. A one-pole smoothed |a| is searched for a local maximum above an adaptive threshold, outside a refractory window of half the inter-onset interval. Beat energy is read from the raw peak (4 → 30 m/s² maps to 0 → 1). Tempo is a smoothed inter-onset interval.
- **Phrase release.** The score marks the last chord as a fermata. The chord is held until the next ictus, which is read as the cut-off. Release time = 3.0 s − 2.7 s × cut-off energy, so 0.3 s for the sharpest cut-off and 3.0 s for the gentlest. When the conductor simply stops beating, the sound still releases after 2.2 beats.
- **Free hand.** Yaw sets the direction and pitch the elevation (−20° to 75°). Palm roll from 10° to 150° sets the width from 0 to 1.
- **Layout of the 8 sources** (recomputed at 50 Hz; texture changes morph with a 0.7 s time constant):

| Texture | Choir S A T B | Electronics (4 partials) |
|---|---|---|
| Point | spread across 12°–72° (by width) around the hand direction | just above the choir |
| Dialogue | choir I at direction + sep/2, choir II at direction − sep/2; sep = 50°–200° (by width) | above each choir |
| Vertical field | around the hand direction, ±(36°–120°) by width; heights from B (low) to S (30° + hand elevation) | a ring at 40° + elevation/2, turning slowly overhead |

- **Diffuse send** = 0.10 / 0.18 / 0.35 (point / dialogue / vertical) + 0.45 × width^1.5, at most 0.8.
- **Conditions:**
  - *Gesture*: the free hand drives the space.
  - *Static*: one fixed frontal image (width 0.35, diffuse 0.3), with no movement in any texture.
  - *Pre-programmed*: fixed keyframes against the beat number, like a fixed-media diffusion plan. It follows the score’s textures but not the conductor’s hand.

## DSP details (gen~)

- **Choir voices.** Each voice uses two detuned band-limited saws (polyBLEP), a one-pole glottal tilt, breath noise, and three parallel formant band-passes (TPT state-variable).
  - The vowel morphs from /o/ to /a/ with the baton’s energy. Formant values come from the formant table in the Csound manual.
  - Bandwidths are kept at least 0.45 × f0, so the high voices still meet their formants.
- **Electronic layer.** Four FM partials (modulator ratio 3, index 0.4–1.3 by brightness) follow the choir notes +12/+12/+24/+36 semitones, each with a slow tremolo.
- **Encoder.** Eight point sources are encoded to 3rd-order ambiX using Cartesian SN3D harmonics. Directions are smoothed as unit vectors (6 Hz) and re-normalised.
  - The diffuse field is the same as in v1: a 16-line Hadamard FDN (RT60 ≈ 2.2 s) whose decorrelated lines feed the 16 ambiX channels directly with weight 1/√(2n+1). This makes it isotropic up to 3rd order.
- **Binaural.** Same as v1: a max-rE decoder onto a 26-point Lebedev grid, then a spherical-head model (Brown & Duda, 1998).
- **Checks.** `python3 tools/hoa_math.py` re-runs the HOA, decoder, binaural and diffuse-field checks.

## Verified behaviour (render of 21 Dec 2026)

This is an **end-to-end check on simulated sensor data**. It shows that the gestures travel correctly through mapping, layout, encoding, decoding and recording. It is **not** a measure of how well real conducting gestures are recognised.

Each take was analysed offline with `tools/analyze_take.py`, which estimates direction from the first-order intensity vector of the ambiX file. |r| = 1 means one point source; values near 0 mean diffuse sound or sound spread all around.

**Gesture take, by section**

| Section | Azimuth | Elevation | \|r\| | Level |
|---|---|---|---|---|
| I · Point | −0.4° | 0.5° | 1.00 | −32.0 dB |
| II · Dialogue | alternates bar by bar: choir I +45°, +65°, +68° · choir II −23°, −86°, −48° | | 0.61 | −27.6 dB |
| II · Stretto | moves 186°/s (one answer per beat) | | 0.50 | −22.5 dB |
| III · Vertical field | | **85°** (sound above the listener) | 0.71 | −21.1 dB |
| Coda · Point | −6° | 5° | 0.94 | −33.4 dB |

- **Beats and level.** All 77 of 77 beats were detected in each take. Peak level was −5.4 dBFS (no clipping). The level range was about 11 dB from piano to forte.
- **Fermata and cut-off.** The fermata was held steadily for 2.8 s (level s.d. 1.4 dB). After the gentle cut-off the sound fell 20 dB in 1.95 s; the designed release was 2.38 s, followed by the reverb tail.
- **CPU.** About 9–13 % (Apple Silicon, 44.1 kHz).

**Same performance, three spatial versions.** All three takes have 77 beats with identical beat energies. Beat times agree to 9 ms on average (46 ms at most; the log resolution is 20 ms). Only the space differs:

| Mean movement of the sound (°/s) | Point | Dialogue | Stretto | Vertical field | Coda |
|---|---|---|---|---|---|
| Gesture | 5.5 | 45.5 | 185.6 | 41.8 | 36.3 |
| Static | 13.2 | 14.8 | 21.0 | 12.4 | 46.1* |
| Pre-programmed | 9.9 | 50.5 | 173.0 | 47.2 | 37.4 |

\*The coda value includes the release and reverb tail, where the direction estimate is noisy. In the static take the small movement elsewhere comes from different voices sounding in turn at fixed places.

## Limitations and next steps

- **The gestures are simulated.** Next: an ESP32 with a 9-axis IMU on each hand, sending the same OSC, then a check against optical motion capture.
- **The binaural renderer is a parametric spherical head.** It has no pinna cues, so elevation and front/back are weak on headphones. The vertical field is fully present in the 16-channel ambiX file (for a 3D loudspeaker array) or with measured HRTFs, for example the IEM *BinauralDecoder* with MagLS.
- **The three conditions are rendered in real time** from a deterministic simulator. For real conductors, the next step is to log the raw sensor stream in the workshops and re-render it offline, so that the stimuli are sample-identical.
- **The choir is synthesised.** The composition in the proposal will use recorded choral and instrumental material with live synthesis.
- **Latency has not been measured yet.** That needs the hardware; a loopback measurement is planned.
- **The mapping runs in `[js]` on Max’s main thread.** The spatial layout is updated at 50 Hz with 6 Hz smoothing. For the latency measurements, the mapping will move off the main thread.

## Files

| File | Role |
|---|---|
| `conductors_space_demo.maxpat` | Main patch (opens in presentation mode). Contains the three `gen~` DSP blocks. |
| `gesture_mapping.js` | Two-hand mapping: ictus, energy, phrase release; direction, elevation, width / diffuse; texture layout; conditions; trajectory log. |
| `score.js` | The 20-bar study: one chord per ictus, texture per bar, which choir sings, the electronic layer, the fermata. |
| `conductor_view.js` | `jsui` display: top view of the listener, the 8 sources, the free hand, condition, texture, beats, sensor status. |
| `simulator.js` | Node for Max script: the scripted 71-second performance as OSC (stands in for the two IMUs); `render3` records all three conditions. |
| `recorder.js` | One switch records the binaural WAV, the 16-ch ambiX WAV and the trajectory CSV of the same take. |
| `tools/` | `build_patch.py` (generates the patch and the gen~ code), `hoa_math.py` (HOA and binaural checks), `analyze_take.py` (offline analysis of takes). |
| `assets/` | Screenshots, the 71-s binaural take, the three condition takes, an example trajectory CSV. |

## OSC protocol (shared by the simulator and the planned hardware)

| Address | Arguments | Meaning |
|---|---|---|
| `/conductor/right/acc` | `ax ay az` (m/s², gravity removed) | baton hand, linear acceleration, ~100 Hz |
| `/conductor/right/gyro` | `gx gy gz` (deg/s) | baton hand, angular rate (received; reserved for articulation) |
| `/conductor/left/euler` | `yaw pitch roll` (deg) | free-hand orientation |
| `/conductor/cue` | `reset` / `end` | restart the score |
| `/demo/dsp`, `/demo/record` | `0/1` | remote control |
| `/demo/play`, `/demo/stop`, `/demo/render3` | – | remote control |
| `/demo/volume` | `0..1` | monitor volume (recordings are taken before it) |
| `/demo/condition` | `gesture` / `static` / `preprog` | spatial condition |

## References

Brown, C. P., & Duda, R. O. (1998). A structural model for binaural sound synthesis. *IEEE Transactions on Speech and Audio Processing*, 6(5), 476–488.
Zotter, F., & Frank, M. (2019). *Ambisonics: A Practical 3D Audio Theory*. Springer Open.

---
Linsen Xu · M.Phil. Music and Media Technologies, Trinity College Dublin · Released under the [MIT License](LICENSE)
