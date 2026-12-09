---
name: render-producer
description: "Use when a cinematic three.js scene has passed look-inspector and needs deliverable output: reproducible fixed-timestep frames, an honest export path (MediaRecorder webm where supported, PNG sequence plus external encode, or blocked), licensed audio after a user gesture, and a delivery report filled with real results. Step 4 of Ghost Cinematics."
---
# Skill: Render Producer

## Purpose

Turn a reviewed cinematic scene into deliverables you can prove: a
deterministic frame sequence, a video where the environment really
supports one, and a delivery report that says exactly what ran. This
skill never promises an export the host cannot perform.

## When to use it

- Step 4 of Ghost Cinematics, after `look-inspector` passed the scene
  against its brief (its evidence exists and is kept).
- The scene follows `../shot-timeline/SKILL.md`: one clock, pure
  evaluation of `t`, `window.cinema.seek(t)` renders any moment exactly.
- Engine wiring follows `../../ghost-game-engine/threejs-3d/SKILL.md`;
  this skill owns export, not renderer setup.

## When not to use it

- A scene that has not passed look review: fix the look first, or the
  export just multiplies the mistakes across hundreds of frames.
- Recording live gameplay or anything driven by wall-clock input: that
  is not a deterministic timeline and this skill's guarantees do not hold.
- Server-side render farms, paid encoding services, photogrammetry:
  out of scope for the pack (see the brief).

## Steps

### 1. Frame count and fixed-timestep stepping

The frame count is plain arithmetic:

frames = duration x fps

Worked example: a 12 s sequence at 30 fps needs 12 x 30 = 360 frames.
Frame `n` (0-based, `n = 0 .. frames - 1`) is rendered at exactly
`t = n / fps`, so the exported frames cover `[0, total)`; `t = total`
is the final hold used by boundary checks, not an extra export frame.
If `duration x fps` is not a whole frame count, fix the sequence
(change `total` or `fps`) before exporting — never round silently and
desync the audio. Floating-point caution: `total * fps` can miss a
whole number by ~1e-13 even when the frame count IS whole (4.1 s ×
30 fps = 122.99999999999999), so a strict `Number.isInteger` wrongly
aborts valid sequences. Round to the nearest integer and require the
product to be within 1e-6 of it: that absorbs float error only — a
genuinely fractional count (0.15 s × 30 fps = 4.5) still throws.

Export stepping replaces the play driver entirely:

```js
// Fixed-timestep export. No requestAnimationFrame timing, no wall clock.
// render(t) is the same seek path the live driver uses (shot-timeline).
async function exportFrames(seq, render, canvas) {
  window.cinema.pause();
  const product = seq.total * seq.fps;
  const frames = Math.round(product);            // absorb float error only
  if (Math.abs(product - frames) > 1e-6)
    throw new Error("duration x fps is not a whole frame count: " + product);
  const files = [];
  for (let n = 0; n < frames; n++) {
    render(n / seq.fps);                          // exact timeline time
    const blob = await new Promise((res) => canvas.toBlob(res, "image/png"));
    if (!blob) throw new Error("canvas readback failed at frame " + n);
    files.push({ name: "frame-" + String(n).padStart(4, "0") + ".png", blob });
  }
  return files;                                   // frame-0000.png ...
}
```

Rules that make the sequence reproducible:

- Read pixels in the same task as the render (as above), or create the
  renderer with `preserveDrawingBuffer: true`. A blank capture usually
  means the buffer was cleared before `toBlob` ran.
- A cross-origin texture without CORS approval taints the canvas and
  `toBlob` throws: that is the **blocked** path below, not a retry loop.
- Same sequence + seed must give pixel-identical frames on re-export.
  Re-export one frame per shot and compare (pixel or hash) before
  delivering; a difference means state leaked outside `(t, seed)`.
- Record with the frames: resolution, profile used, seed, fps, total,
  and the sequence file's path. Name frames `frame-0000.png` upward.
- Never step by "however much time passed": wall-clock capture drops
  and duplicates frames and can never be re-rendered exactly.

### 2. The honest export decision tree

Check capabilities at runtime, in this order, and record what answered.
Never assume a browser can do something because another one could.

**Path A — deterministic PNG sequence (always the baseline).**
If step 1 produced frames, this path works. Deliver the sequence plus
external encode instructions the recipient can run themselves:

```sh
# ffmpeg is an external tool the recipient installs; the browser did not encode.
ffmpeg -framerate 30 -i frame-%04d.png -c:v libx264 -pix_fmt yuv420p out.mp4
```

The MP4 here is produced by the recipient's own ffmpeg, not by the
browser. Say that plainly. Odd frame dimensions need `-vf "pad=ceil(iw/2)*2:ceil(ih/2)*2"`
because yuv420p requires even width and height.

**Path B — in-browser MediaRecorder webm (only where supported).**
Probe before offering it:

```js
const canRecord =
  typeof MediaRecorder !== "undefined" &&
  typeof HTMLCanvasElement.prototype.captureStream === "function" &&
  ["video/webm;codecs=vp9", "video/webm;codecs=vp8", "video/webm"]
    .some((m) => MediaRecorder.isTypeSupported(m));
```

If `canRecord` is true, record `canvas.captureStream(fps)` while the
live driver plays the timeline once, and report the exact mime type
`isTypeSupported` accepted. Limits to state in the report, every time:

- MediaRecorder captures in real time against the wall clock: a slow
  frame is a dropped or held frame. It is a preview-grade recording,
  NOT the deterministic deliverable — Path A remains the reproducible
  artifact even when B succeeds.
- The container is webm. A browser alone cannot promise MP4: never
  label a button or a report "Export MP4". MP4 only exists via Path A's
  external encode, and the report says who ran it.
- The recorded file's duration must be checked against `total`
  (decode it, or measure playback); a mismatch is a **failed** row.

**Path C — blocked.** If frame readback fails (tainted canvas, no
WebGL, readback error) and recording is unsupported, stop. Fill the
delivery report with **blocked**, name the exact error, and deliver the
scene plus sequence file so someone on a capable host can run step 1.
A fake or dead export button is worse than an honest blocked report.

### 3. Audio: gesture first, licence always

- Browsers block audio until a user gesture. Create or resume the
  `AudioContext` only inside a click/tap handler; autoplaying a muted-
  until-click scene is fine, autoplaying sound is not.
- Every audio asset needs a recorded licence before it ships: file
  name, source URL or "composed by us", licence name, and the date
  checked. No recorded licence, no asset — silence is a valid delivery.
- Audio is mixed during the external encode (Path A), e.g.
  `ffmpeg -framerate 30 -i frame-%04d.png -i track.wav -c:v libx264 -pix_fmt yuv420p -c:a aac -shortest out.mp4`.
  Align the track to `t = 0` of the timeline and state its start offset.
- If audio was requested but cannot be included (licence missing,
  gesture never happened, encode not run), the report row is **not run**
  or **blocked** with the reason — never **passed**.

### 4. Fill the delivery report honestly

Copy `../templates/delivery-report.md` and fill every row with one of
**passed / failed / not run / blocked**, each backed by evidence:

- **passed**: the check ran on this build and the artifact exists
  (frame count matches `duration x fps`, determinism compare matched,
  cut boundaries clean, recorded webm duration matches `total`).
- **failed**: the check ran and the result was wrong. Say what and where.
- **not run**: the check was skipped and why (no ffmpeg on this host,
  audio not requested). Never dress a skip as a pass.
- **blocked**: the environment prevented the check (tainted canvas,
  no MediaRecorder, WebGL context lost). Quote the exact error.

Hard rules for the report:

- Name the real export path used (A, B or C) and its limits; if both
  A and B ran, say B is preview-grade and A is the deliverable.
- Every number in the report (frames, fps, duration, file size) comes
  from a tool or a measurement on this run, not from the plan.
- No claim the host cannot prove: no "MP4 included" without an MP4
  file someone produced and checked, no "audio mixed" without the
  encode command's output.

## Output checklist

- [ ] `frames = duration x fps` computed and integer; frame files named
      and counted; one re-exported frame per shot compared identical.
- [ ] Export path A / B / C named with the runtime capability answers.
- [ ] No MP4 promise anywhere the browser alone cannot keep.
- [ ] Audio: gesture-gated, every asset's licence recorded, or a
      not run / blocked row explaining its absence.
- [ ] `delivery-report.md` filled: every row passed / failed / not run /
      blocked with evidence; nothing claimed that did not run.
