# Quality profiles

Three tiers for every cinematic scene built with this pack. A profile is a
**requirement set**, not a menu of options: the scene brief names one profile
per target device class, and the scene must meet every rule of that profile.
Ship the lowest profile the device can run well; never promise a device you
have not measured.

Every profile shares these base rules:

- Renderer settings from the engine skill `threejs-3d` apply (antialias,
  sRGB output, ACES tone mapping, resize handling, WebGL-failure message).
- One loop; movement is a pure function of timeline time, never wall clock
  (see the `shot-timeline` contract in the project brief).
- The first screen shows an HTML title or overlay within a few seconds even
  on software WebGL; the canvas alone is never the only loading state.
- Frame-time numbers are measured and reported per profile in the delivery
  report. "Smooth" without a number is not a result.

## light — phones and software WebGL first

For mid-range phones, low-end laptops, and headless/software renderers.

- **No post-processing of any kind.** No composer, bloom, depth of field,
  motion blur, SSAO or film grain passes. Fog and emissive materials are
  allowed: they are cheap scene features, not passes.
- Pixel ratio capped at `Math.min(devicePixelRatio, 1.5)`.
- Simple materials only: `MeshLambertMaterial` or `MeshBasicMaterial`;
  vertex colours instead of extra texture fetches where possible.
- Shadows off. Fake contact shadows with a dark transparent plane or a
  baked darkening in vertex colours.
- One directional light plus one hemisphere or ambient light. No extra
  point/spot lights beyond these two.
- Draw calls under 100; instancing or merged geometry for repeats.
- Textures at most 512 px per side, few of them; prefer flat colour.
- Target: usable playback (report the measured frame time; do not claim a
  frame rate for a device you did not test on).

## standard — the default for a mixed audience

For typical laptops and recent phones. This is the profile a brief picks
when it names no device class.

- **At most one post-processing effect** (for example a gentle bloom OR a
  vignette pass — pick one, not a stack). It must be switchable off at
  runtime, and the scene must still look complete without it.
- Pixel ratio capped at `Math.min(devicePixelRatio, 2)`.
- `MeshStandardMaterial` allowed with restrained roughness/metalness maps;
  textures at most 1024 px per side.
- One shadow-casting directional light with a tight shadow camera and
  1024 px shadow map; all other lights cast no shadows.
- Draw calls under 200; instancing for repeats, merged static scenery.
- If the first second of playback averages under 30 fps, fall back to the
  light profile automatically and record the fallback in the delivery
  report.

## high — desktop-first showcase

For desktop GPUs and recorded/exported output. Never the default for a
scene that must play on phones.

- Full pipeline allowed: composer with bloom, depth of field, tone
  grading; `PCFSoftShadowMap`; environment lighting (PMREM).
- Pixel ratio capped at `Math.min(devicePixelRatio, 2)` even here; higher
  ratios buy little and cost a lot.
- Textures up to 2048 px per side; `MeshStandardMaterial` or
  `MeshPhysicalMaterial` where the look needs it.
- Draw calls under 300; instancing and merging still required.
- Every high-only feature must degrade cleanly: turning the composer off
  must leave a complete standard-profile scene, not a broken one.
- A phone visiting a high-profile scene is served the light profile, not
  a slower high profile. State the switch on screen or in the report.

## Choosing and recording

1. The scene brief names the profile per device class (for example
   "light on phones, standard on desktop").
2. The choice is saved (for example in `localStorage`) and switchable.
3. The delivery report lists which profile was measured, the frame-time
   numbers, and any automatic fallback that fired.
4. Upgrading a scene's profile is a review change: `look-inspector`
   evidence must be retaken at the new profile.
