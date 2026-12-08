---
name: shot-timeline
description: "Use when a cinematic three.js scene needs its animation core: one deterministic clock, shots as data, exact seeking, sequence validation and window.cinema controls. Step 2 of Ghost Cinematics, after a filled scene brief."
---
# Skill: Shot Timeline

## Purpose

Build the animation core of a cinematic scene so that any moment can be
re-rendered exactly: one clock, shots as data, and a pure evaluation from
timeline time `t` to camera and scene state. This is what makes motion
testing, look review and frame export possible later in the pack.

## When to use it

- Step 2 of Ghost Cinematics, after `scene-director` produced a filled
  `templates/scene-brief.md`.
- Any cinematic three.js scene (intro, reveal, preview, title sequence)
  that must be seekable, testable or exportable frame-by-frame.
- Engine wiring follows `../../ghost-game-engine/threejs-3d/SKILL.md`;
  this skill owns the timeline, not the renderer setup.

## When not to use it

- Gameplay. Games use the game pack's `game-loop-contract` and
  `window.game`; cinematics have no win/lose state and this skill is
  **not** the game loop contract.
- Interactive free cameras, orbit controls or anything the viewer steers:
  a shot timeline is authored, not driven by input.
- Physics-driven or simulation-heavy scenes whose state cannot be
  re-evaluated at an arbitrary `t` (see the one-clock rule below).

## Steps

### 1. One clock

Every animated value is a **pure function of timeline `t` (seconds) and a
recorded integer seed**. Same `(t, seed, sequence)` in, same frame out.

Banned inside scene state and evaluation:

- `Date.now()` and reading `performance.now()` (the driver in step 4 is
  the only place a wall clock may be read, to advance `t`).
- Unseeded `Math.random()`. Randomness comes from a seeded function of
  `(seed, index)` only, e.g.:

```js
// Deterministic per (seed, n): xorshift32 mix, no stored state.
function rand01(seed, n) {
  let x = (seed ^ Math.imul(n + 1, 0x9e3779b1)) >>> 0;
  x ^= x << 13; x >>>= 0;
  x ^= x >>> 17;
  x ^= x << 5; x >>>= 0;
  return x / 4294967296;
}
```

- Non-replayable accumulation: `position += velocity * delta`, physics
  integrators, particles whose state depends on frame history, temporal
  post effects that blend with the previous frame. If a value depends on
  what happened before `t`, it cannot be seeked; rewrite it as a closed
  function of `t` or cut it.

### 2. The shot record

Shots are data, never hand-written animation code per shot. One record:

| Field | Type | Rule |
| --- | --- | --- |
| `id` | string | unique, lower-case kebab (`^[a-z0-9]+(-[a-z0-9]+)*$`) |
| `start` | number | seconds from 0 |
| `duration` | number | seconds, > 0 |
| `camera` | object | `from`/`to` pair **or** `curve`, plus `easing` |
| `lens` | object | `fov` in degrees |
| `focusTarget` | string | names an object that exists in the scene |
| `transitionIn` / `transitionOut` | string | `cut`, `fade` or `dissolve` |
| `transitionInDuration` | number | seconds the incoming transition spans; 0 for `cut` |
| `transitionOutDuration` | number | seconds; only the last shot may be > 0 (fade to black) |
| `effects` | object | per-shot overrides, only where the profile allows |

Camera forms: `from` and `to` are each `{position: [x,y,z], lookAt:
[x,y,z]}` and the camera interpolates between them with `easing`
(`linear`, `easeIn`, `easeOut`, `easeInOut`). Or `curve` is
`{points: [[x,y,z], ...at least 2], lookAt: [x,y,z]}` sampled by the same
eased fraction. A record uses one form, not both.

Transitions have a length and a defined render, so no agent invents
them:

- The incoming shot's `transitionInDuration` (`d`) governs the boundary.
- **`cut`**: `d = 0`; the frame at the boundary is the incoming shot's
  first frame, nothing blends.
- **`fade`**: dip through black. Over the last `d` seconds of the
  outgoing shot its frame dims linearly to black; over the first `d`
  seconds of the incoming shot it rises linearly from black. The first
  shot's `fade` rises from black at `t = 0`; the last shot's
  `transitionOut: fade` dims to black over its `transitionOutDuration`.
- **`dissolve`**: over the first `d` seconds of the incoming shot, mix
  the outgoing shot's **frozen final frame** with the incoming shot's
  live frame, mix factor `u = (t − start) / d` from 0 to 1. Ownership
  does not change: the incoming shot owns `t`; the outgoing shot is
  only sampled at its own end for the mix. The first shot cannot
  dissolve (there is nothing to mix from).

Brightness and the mix factor are pure functions of `t` — step 4's
`evaluate` returns them.

The sequence file also declares `title`, `seed` (integer), `total`
(seconds), `fps` (positive integer), `profiles` (device class →
`light`/`standard`/`high`, see `../references/quality-profiles.md`),
`targets` (the scene's named objects, the registry `focusTarget` is
checked against) and `reducedMotion` (step 7).
Working example: `../templates/sequence.example.json`.

### 3. Validation (run before any rendering)

Reject the sequence with a named error if any rule fails:

- **V1** `title` non-empty; `seed` integer; `total` > 0; `fps` positive
  integer; every `profiles` value is `light`, `standard` or `high`;
  `targets` a non-empty list of unique strings.
- **V2** `shots` non-empty; every `id` unique and kebab-case.
- **V3** Shots tile `[0, total]`: sorted by `start`, first `start` is 0,
  each `start` equals the previous `start + duration` (no gaps, no
  overlaps), last end equals `total`, and durations sum to `total`.
- **V4** Each camera has exactly one form (`from`+`to` or `curve`); all
  positions/lookAts are 3 finite numbers; `curve.points` has ≥ 2 points;
  `easing` is one of the four named easings.
- **V5** `lens.fov` finite, between 10 and 120 degrees.
- **V6** Every `focusTarget` is in `targets`, and the built scene really
  contains an object for every name in `targets` (check at build time).
- **V7** Transitions are `cut`, `fade` or `dissolve`, and at every inner
  boundary `shots[i].transitionOut === shots[i+1].transitionIn`.
  `transitionInDuration` is finite and ≥ 0 on every shot: `cut` ⇒ 0;
  `fade`/`dissolve` ⇒ > 0 and ≤ half the shorter of the incoming shot
  and the outgoing shot (for the first shot, ≤ half its own duration),
  so transition windows never overlap. The first shot's `transitionIn`
  is `cut` or `fade`, never `dissolve`. `transitionOutDuration` is 0 on
  every shot except the last; on the last, `fade` ⇒ > 0 and ≤ half its
  duration, `cut` ⇒ 0.
- **V8** `effects` keys are from `bloom`, `vignette`, values finite in
  `[0, 1]`. Overrides apply only where the device profile allows them:
  `light` ignores all; `standard` runs at most one effect kind; `high`
  runs what the profile names. An override never upgrades a profile.
- **V9** All numbers finite (no `NaN`, no `Infinity`).
- **V10** `reducedMotion` is present and is exactly one of:
  `{"mode": "static-frame", "t": <finite, 0 ≤ t ≤ total>}` or
  `{"mode": "slow-pan", "shot": <an existing shot id>, "speed": <finite,
  0 < speed ≤ 0.25>}`. No other mode, no missing field.

Ownership is half-open: shot `i` owns `[start, start + duration)`;
`t === total` renders the last shot's final frame.

### 4. Pure evaluation and the driver

One function turns `(t, sequence)` into camera state; nothing else moves
the camera. Original example — a straight `from`/`to` shot, no state:

```js
const EASINGS = {
  linear: (u) => u,
  easeIn: (u) => u * u,
  easeOut: (u) => 1 - (1 - u) * (1 - u),
  easeInOut: (u) => (u < 0.5 ? 2 * u * u : 1 - 2 * (1 - u) * (1 - u)),
};
const lerp3 = (a, b, u) => a.map((v, i) => v + (b[i] - v) * u);

// Pure: reads only its arguments. Same (t, seq) -> same frame.
// Shots are in start order (V3 guarantees the tiling).
function evaluate(t, seq) {
  const clamped = Math.min(Math.max(t, 0), seq.total);
  let i = seq.shots.length - 1;
  for (let k = 0; k < seq.shots.length; k++) {
    if (clamped < seq.shots[k].start + seq.shots[k].duration) { i = k; break; }
  }
  const shot = seq.shots[i];
  const prev = i > 0 ? seq.shots[i - 1] : null;
  const local = clamped - shot.start;
  const u = Math.min(Math.max(local / shot.duration, 0), 1);
  const e = EASINGS[shot.camera.easing](u);
  const { from, to } = shot.camera;

  // Transition state, all pure in t (semantics in step 2).
  let brightness = 1;            // 0 = black, 1 = full
  let mixFactor = 0;             // dissolve weight of the incoming shot
  let mixFromShotId = null;      // whose frozen final frame to mix with
  const dIn = shot.transitionInDuration;
  if (shot.transitionIn === "fade" && local < dIn) {
    brightness = local / dIn;    // rise from black (also the first shot at t=0)
  } else if (shot.transitionIn === "dissolve" && local < dIn) {
    mixFactor = local / dIn;
    mixFromShotId = prev.id;     // outgoing shot sampled at its own end
  }
  // Dim the last d seconds of the OUTGOING shot at a fade boundary.
  // d is the incoming shot's transitionInDuration (step 2), and this
  // runs while the outgoing shot still owns t. V7 keeps the incoming
  // rise and this dim in separate windows, so they never both apply.
  const next = i < seq.shots.length - 1 ? seq.shots[i + 1] : null;
  const end = shot.start + shot.duration;
  if (next && shot.transitionOut === "fade") {
    const d = next.transitionInDuration;
    if (clamped > end - d) brightness = (end - clamped) / d;
  }
  const dOut = shot.transitionOutDuration;
  if (!next && shot.transitionOut === "fade" &&
      dOut > 0 && clamped > seq.total - dOut) {
    brightness = (seq.total - clamped) / dOut;                  // fade to black
  }

  return {
    shotId: shot.id,
    position: lerp3(from.position, to.position, e),
    lookAt: lerp3(from.lookAt, to.lookAt, e),
    fov: shot.lens.fov,
    focusTarget: shot.focusTarget,
    brightness: Math.min(Math.max(brightness, 0), 1),
    mixFactor,
    mixFromShotId,
  };
}
```

The renderer applies `brightness` as a full-screen dim (multiply the
final colour), and when `mixFactor > 0` renders the outgoing shot's
frozen final frame and the live frame and mixes them by `mixFactor`.
Both are functions of `t` alone, so seeking shows the transition too.

A `curve` camera samples its points by the same eased `u` (piecewise
linear along the points). Scene animation (doors, lights, props) follows
the same pattern: pure functions of `t` and `seed`.

The driver is the **only** clock reader. Each animation frame it reads
the wall clock once, advances `t` by the delta (capped at 0.05 s so a
slow frame never jumps the story), clamps to `[0, total]`, then calls
`evaluate(t, seq)` and applies the result. Seeking just sets `t` and
calls the same path — there is no separate "seek rendering".

### 5. The `window.cinema` control surface

Expose exactly this small object so browser checks and `look-inspector`
can drive the scene:

```js
window.cinema = {
  play() { playing = true; },
  pause() { playing = false; },
  restart() { t = 0; playing = true; render(t); },
  seek(seconds) { t = clamp(seconds, 0, seq.total); render(t); },
  get time() { return t; },
  get duration() { return seq.total; },
  get shots() { return seq.shots.map((s) => ({ id: s.id, start: s.start, duration: s.duration })); },
};
```

`play`, `pause`, `restart`, `seek(t)` are functions; `time`, `duration`,
`shots` are readable values. This mirrors the game pack's `window.game`
idea so checks can drive it, but it is **not the game loop contract**:
there is no title/playing/over state machine and no win/lose state.
Buttons that call these must work on click and tap (pointer events).

### 6. Tests (run them, record the results)

**Determinism test.** With the scene loaded: `seek(7.3)`, capture the
frame (canvas pixels or hash); `seek(0)`, `seek(11.9)`, then `seek(7.3)`
again and capture. The two captures must be identical. Repeat for one
`t` per shot. A difference means state leaked outside `(t, seed)` — find
the accumulator, don't loosen the test.

**Cut-boundary test.** For every inner boundary `b` between shots,
capture frames at `b - 1/fps`, `b`, `b + 1/fps` (for the 12 s example at
30 fps: 3.967/4/4.033 and 8.967/9/9.033). Check: no black or white flash
frame at a `cut`, no pop in subject position that the transition does
not explain, and the frame at `b` belongs to the incoming shot
(half-open ownership). For a `fade`, brightness must move smoothly
across the boundary, never step. For a `dissolve`, also capture
`b + dIn/2`: it must show both frames mixed (roughly half weight each),
and `evaluate` must report `mixFromShotId` = the outgoing shot with
`mixFactor` ≈ 0.5 there, 0 at `b + dIn`.

### 7. Reduced motion

Read `prefers-reduced-motion` (and honour changes to it). When reduced:
do not autoplay; render the declared `reducedMotion` fallback instead —
either `{"mode": "static-frame", "t": <a time inside [0, total]>}` or
`{"mode": "slow-pan", "shot": <id>, "speed": <number, 0 < speed ≤ 0.25>}`
which drifts within that one shot only, no cuts. `speed` is the fraction
of that shot's camera path travelled per second of wall time: at
`speed = 0.1` the shot's full move takes 10 s instead of its authored
duration; the eased fraction is `min((wallSeconds * speed), 1)` and
holds at the end. Play stays available as an explicit user choice. The
fallback is declared in the sequence file and validated by V10.

## Done means

- Sequence passes V1–V10 (run the validator, keep its output).
- Determinism test passes for one `t` per shot; captures kept.
- Cut-boundary frames captured at every boundary; no flash or pop.
- `window.cinema` responds to play/pause/restart/seek at phone width.
- Reduced-motion path renders the declared fallback.
- Numbers and captures recorded in `../templates/delivery-report.md`.
