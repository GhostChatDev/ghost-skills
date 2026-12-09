---
name: look-inspector
description: "Use when a running cinematic three.js scene must be reviewed against its brief: shot screenshots, stepped motion evidence per cut, console report and measured frame times, judged on a fixed rubric with at most 3 review rounds. Step 3 of Ghost Cinematics, after shot-timeline."
---
# Skill: Look Inspector

## Purpose

Review a running cinematic scene against its scene brief with evidence a
person can check: pictures, stepped frames, console output and measured
numbers. Separate what was seen from what is guessed, cap the revision
loop at 3 rounds, and never claim a fix worked without a new screenshot.

## When to use it

- Step 3 of Ghost Cinematics: a scene built with `shot-timeline` runs,
  exposes `window.cinema`, and its filled scene brief exists.
- After any visual change to a cinematic scene, before `render-producer`
  exports anything.
- Engine and browser habits come from
  `../../ghost-game-engine/web-game-testing/SKILL.md` — use its console
  capture, software-WebGL flags and phone-width checks by reference;
  this skill does not restate them and adds only what cinematics need.

## When not to use it

- Gameplay testing: that is `web-game-testing` and the game loop
  contract. Cinematics have no win/lose state.
- A scene that does not run yet: fix the build first. This skill reviews
  a running scene, it does not debug a blank page from scratch.
- Judging feel, story quality or taste: a rubric pass is not a claim
  that the scene is beautiful. People decide that.

## Steps

### 1. The evidence set (exactly these artifacts count)

Capture everything through `window.cinema.seek(t)` so frames are exact
and reproducible — never grab frames off a wall-clock playback. Save
under `evidence/r<N>/` (N = review round, 1–3). Only these artifacts
count as evidence; anything else is a note, not proof.

- **Shot stills.** For every shot: three PNG screenshots, named
  `<shot-id>-start.png`, `<shot-id>-middle.png`, `<shot-id>-end.png`.
  Stills judge composition and silhouette, so they must be taken at
  full brightness — outside the shot's own fade/dissolve windows,
  which belong to the cut evidence below, not to the stills:
  - `tin` = the shot's `transitionInDuration` when `transitionIn` is
    `fade` or `dissolve`, else 0.
  - `tout` = the larger of: the shot's own `transitionOutDuration`
    when `transitionOut` is `fade` (only the last shot may be > 0,
    per shot-timeline V7), and the NEXT shot's `transitionInDuration`
    when that shot's `transitionIn` is `fade` — an inner fade dims
    this shot over its last `dIn` seconds (shot-timeline step 2).
    Else 0. A `dissolve` never dims the outgoing live frame (it mixes
    a frozen final frame), so it adds nothing to `tout`.
  - start still: `t = start + max(0.5/fps, tin + 0.5/fps)`
  - end still: `t = start + duration − max(0.5/fps, tout + 0.5/fps)`
  - middle still: `t = start + duration/2`, clamped into
    `[startStill, endStill]` if a long transition pushes it inside.
  If `startStill >= endStill` the shot is nothing but transition:
  that is a sequence defect — report it, do not capture black stills
  and score them. Take the set at desktop 1280×720 and at phone
  390×844 (suffix `-phone`). Every capture stays inside the shot's
  half-open ownership `[start, start + duration)`.
  Example (`../templates/sequence.example.json`, 30 fps): `establish`
  fades in over 0.8 s, so its start still is at t ≈ 0.817, not 0.017;
  `pull-back-title` fades out over the last 0.5 s, so its end still is
  at t ≈ 11.483, not 11.983.
- **Stepped motion sequence per cut, covering the whole transition.**
  For every inner boundary `b` between shots, let `dIn` be the incoming
  shot's `transitionInDuration` when `transitionIn` is `fade` or
  `dissolve`, else 0.
  - Hard cut (`dIn = 0`): five PNGs at `b − 2/fps`, `b − 1/fps`, `b`,
    `b + 1/fps`, `b + 2/fps`, named
    `cut-<outgoing-id>-to-<incoming-id>-f1.png` … `-f5.png`.
  - `dissolve` (`dIn > 0`): eight PNGs spanning the mix window —
    `b − 2/fps`, `b − 1/fps`, `b`, `b + dIn/4`, `b + dIn/2`,
    `b + 3dIn/4`, `b + dIn`, `b + dIn + 1/fps` — named `-f1.png` …
    `-f8.png`. The `b + dIn/2` frame is the same mid-mix check
    `shot-timeline` runs: both shots mixed there, no pop mid-dissolve.
  - `fade` (`dIn > 0`): eleven PNGs spanning the FULL dip-to-black
    window `[b − dIn, b + dIn]`. Shot-timeline dims the outgoing shot
    over `[b − dIn, b]` before it rises again, so sampling only from
    `b − 2/fps` would miss the whole first half of the dip. Capture
    `b − dIn − 1/fps` (full-brightness reference), `b − dIn`,
    `b − 3dIn/4`, `b − dIn/2`, `b − dIn/4`, `b`, `b + dIn/4`,
    `b + dIn/2`, `b + 3dIn/4`, `b + dIn`, `b + dIn + 1/fps` — named
    `-f1.png` … `-f11.png`. Brightness must fall smoothly to black
    at `b` and rise smoothly after it: no flash or pop on either side.
  One sequence per cut, not one per scene.
- **Stepped sequence for the opening and closing transitions.** The
  first shot's fade-in and the last shot's fade-out are not inner
  boundaries but still need motion evidence. When the first shot has
  `tin > 0`: five PNGs at `0`, `tin/4`, `tin/2`, `3·tin/4`, `tin`,
  named `open-fade-f1.png` … `-f5.png`. When the last shot has
  `tout > 0`: five PNGs at `total − tout`, `total − 3·tout/4`,
  `total − tout/2`, `total − tout/4`, `total`, named
  `close-fade-f1.png` … `-f5.png`. Judge them like any fade window:
  smooth brightness steps, no flash, no pop.
- **Console report.** A text file `console.txt` with every uncaught
  error, console error and warning, and failed network request seen
  during one full play-through plus all seeks, captured the way
  `web-game-testing` describes. Zero lines is a result; an uncaptured
  console is not.
- **Frame times per quality profile.** A JSON file `frametimes.json`
  measured while playing (not seeking): for each profile the scene
  declares (`light`, `standard`, `high` — see
  `../references/quality-profiles.md`), discard 30 warm-up frames, then
  record the next 120 frame deltas as median / p95 / max in ms, plus
  `renderer.info.render.calls`. Record the device or CI runner and
  whether rendering was software WebGL: a software-WebGL number is a
  floor, not a promise about real GPUs, and must be labelled as such.

A round without all four artifact kinds is incomplete: say which are
missing and why; do not review as if they existed.

### 2. The rubric (judge only from the evidence)

Score each criterion pass / fail / can't-tell, and cite the artifact
file the judgement comes from. "Can't-tell" needs the missing artifact
named.

| Criterion | Pass means |
| --- | --- |
| Composition | The brief's hero subject is clearly the focus in every shot still: not cropped by the frame edge, not buried behind scenery, horizon not tilted unless the brief asks for it. |
| Silhouette | The subject reads as one clear shape against its background in the middle still of every shot — no merging into same-value clutter. |
| Palette discipline | Colours on screen stay inside the brief's palette (plus light/shadow variation of it); no stray saturated colour the brief never named. |
| One light direction | Highlights and shadows in all stills of a shot agree with the brief's single light direction; no second competing shadow direction. |
| Material believability | Materials match the chosen style's rules (e.g. flat low-poly stays matte and faceted; voxel stays crisp) — believable for the style, not photoreal by default. |
| Motivated camera moves | Every camera move has a reason stated in the brief (reveal, focus, settle); the stepped sequences show smooth motion toward that reason, no drift or wander. |
| Phone-width layout | The 390×844 stills keep the subject framed, HUD/title text readable and uncut, and controls tappable; nothing scrolls sideways. |

Cuts additionally pass only when their stepped sequence shows no black
or white flash at a `cut`, no unexplained subject pop, and smooth
brightness across the whole `fade` or `dissolve` window. The opening
and closing fade sequences (`open-fade-*`, `close-fade-*`) are judged
by the same rule; a missing one makes that criterion can't-tell.

### 3. Observations vs inferences (write them separately)

- **Observation:** what an artifact shows or a number says.
  "`hero-push-middle.png`: the lantern's left third is outside the
  frame." "`frametimes.json`: light profile p95 = 41 ms on software
  WebGL."
- **Inference:** a guess at the cause or the fix. "The lookAt target is
  probably offset; try shifting it +0.4 x."

Every review lists observations first, each with its artifact, then
inferences clearly labelled as guesses. An inference never appears in
the evidence set, and a rubric score never rests on an inference alone.

### 4. The review loop (max 3 rounds, then stop)

One round = capture the evidence set → score the rubric → list fixes →
apply fixes → capture again. Rules:

- **At most 3 rounds.** After round 3, stop looping even if issues
  remain: write the remaining issues into the review with their
  evidence and hand them to the owner as open items. A fourth "quick
  look" is a fourth round and is not allowed.
- **Never claim a fix without a new screenshot.** A fix is confirmed
  only by a fresh artifact in the next round's `evidence/r<N>/` folder
  showing the criterion now passes. "Should be fixed" is an inference,
  not a result. Re-running old captures proves nothing.
- Each round's report says: criteria that passed (with files), criteria
  that failed (with files), what changed since the last round, and what
  was not re-checked.
- Console errors and frame-time regressions block a pass regardless of
  how the stills look.

### 5. Blocked: when no browser is available

The review is **blocked** — not passed, not failed — when the evidence
set cannot be captured: no browser can be launched in the environment,
or WebGL cannot start even with the software-rendering flags from
`web-game-testing`, or the host offers no screenshot path. Then:

- Record exactly what was tried and the exact error text.
- Mark every rubric criterion "can't-tell (blocked)", never pass.
- A code read-through may be included, labelled as inference only; it
  never substitutes for an artifact.
- Report status `blocked` in `../templates/delivery-report.md` and say
  what environment would unblock it. `render-producer` must not treat
  a blocked review as a pass.

## Done means

- All four artifact kinds captured per round, named as above.
- Every rubric criterion scored with an artifact citation or an
  explicit can't-tell.
- Observations and inferences written in separate lists.
- At most 3 rounds; remaining issues reported, not looped away.
- Every claimed fix confirmed by a new screenshot in a later round.
- Results (or the blocked status) recorded in
  `../templates/delivery-report.md`.
