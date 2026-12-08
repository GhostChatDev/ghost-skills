# Delivery report

Fill this after `look-inspector` and `render-producer` run. Every line is a
result you actually saw from a tool, a check or a measurement. Never mark a
line `passed` without the evidence named next to it. An honest `not run`
beats an invented `passed`.

## Identity

- **Scene / brief:** (title; link to the filled scene brief)
- **Sequence file:** (path; total duration; shot count)
- **Profiles delivered:** (e.g. light on phones, standard on desktop)
- **Date / renderer / browser tested:**

## Checks

Mark each: **passed / failed / not run / blocked** (blocked = something
outside your control stopped it; say what).

| Check | Result | Evidence (file, command output, or measurement) |
| --- | --- | --- |
| Build passes; zero console errors on load | | |
| seek(t) twice → identical frames (pixel or hash compare) | | |
| Every cut boundary: frame before / at / after, no flash or pop | | |
| Shot durations sum to total; validator rejects a bad sequence | | |
| Play / pause / restart / seek work at phone width | | |
| Frame time measured per profile (write the numbers) | | |
| Reduced-motion path renders a calm static or slow-pan version | | |
| WebGL context loss handled: message + restore, no white screen | | |

## Frame-time numbers

| Profile | Device / renderer | Measured frame time | Automatic fallback fired? |
| --- | --- | --- | --- |
| | | | |

## Export

- **Real export path used:** (e.g. frame sequence + external encode, or
  MediaRecorder webm — name what actually ran, and its limits)
- **Fixed-timestep stepping confirmed:** (frames stepped by 1/fps, never
  wall-clock capture)
- **Video delivered:** (yes: format, length, size / no: frame sequence
  delivered instead, and why)
- **Audio:** (none / asset names with recorded licences; playback only
  after a user gesture)

## Observations vs inferences

- **Observed:** (what the screenshots, motion sequences and numbers show)
- **Inferred:** (what you believe but did not measure — label it)
- **Unknown / not tested:** (devices, browsers, encoders you did not try)

## Honest limits

- (what this delivery does NOT prove; upstream claims are untested by us —
  see `references/source-notes.md`)
