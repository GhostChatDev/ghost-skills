# Source notes: what we studied, what we did not take

## The upstream source

Repository: https://github.com/michaelheina/threejs-cinematic-skill-for-agents

Facts verified via the GitHub API on **2026-12-08** (recorded in
[../../../docs/repositories.md](../../../docs/repositories.md), the only
place licence and version claims may be copied from):

- Public repository, MIT licence, JavaScript.
- Default branch `main`.
- Created 2026-12-04, last push 2026-12-04.

Nothing else about it is claimed here. Star counts, quality, popularity and
model compatibility were not recorded and must not be quoted.

## What we studied (ideas, not text)

These behaviours were observed and are worth learning from. Every skill,
schema and template in this pack is written by us from the behaviour, in our
own words and structure:

1. **One shared timeline drives all animation.** Seeking to a time renders
   that exact frame, which makes frame export and motion testing possible.
2. **Shots are structured data** — camera path, lens, focus, effects,
   duration — not hand-written animation code per shot.
3. **Motion is tested, not just stills**: cut boundaries, stepped frame
   sequences, flicker checks, phone layouts.
4. **Export is a multi-stage pipeline** (fixed-time frames, encode, mix
   audio), documented honestly as such rather than as a magic MP4 button.

## What we did NOT take

- No upstream file is vendored, renamed, pasted or lightly edited. MIT would
  allow reuse with attribution; we choose not to reuse anyway.
- No upstream skill text, prompt wording, schema field names copied as-is,
  demo scene, asset or configuration.
- No claim that our pack behaves identically to upstream: we wrote our own
  contracts (see the project brief) and they differ in scope and wording.

## Untested claims

- Any visual quality, performance or frame-rate claim made upstream is
  **untested by us**. We have not run upstream code, measured it, or
  reproduced its results.
- Our own rules in this pack are likewise unproven until the demo milestone
  (M6 in the project brief) runs them end to end. Until then, treat every
  rule as a written requirement, not a measured result.
- Export capability varies by browser and host. Nothing in this pack
  promises a video encoder exists; `render-producer` must report the real
  path used.

## The photo boundary

A reference photo is an **interpretation target**, never an accurate 3D
reconstruction. Hidden geometry is invented, not recovered. This pack
directs scenes; it does not do photogrammetry, and no skill may imply it
can rebuild a photographed object exactly.
