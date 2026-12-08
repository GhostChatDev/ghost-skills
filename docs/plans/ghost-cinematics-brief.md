# Ghost Cinematics — project brief

Status: approved direction, nothing built yet.
Owner: Paul Bernard (Ghost). Date: 2026-12-08.
Target repo: GhostChatDev/ghost-skills, new pack `skills/ghost-cinematics/`.

## 1. Goal

Give Ghost Code agents an original, reusable skill pack for cinematic
browser scenes: game intros, product reveals, world previews and short
title sequences rendered with three.js. A scene brief in, a directed
shot sequence out, with evidence that it actually looks and runs right.

This is NOT a game pack and NOT an engine skill. Engine wiring stays in
`skills/ghost-game-engine/threejs-3d/SKILL.md`; this pack references it.

## 2. What we studied (and only studied)

Upstream: https://github.com/michaelheina/threejs-cinematic-skill-for-agents
Verified via GitHub API on 2026-12-08: public, MIT licence, JavaScript,
default branch `main`, created 2026-12-04, last push 2026-12-04.

Observed behaviour worth learning from (ideas, not text):
- One shared timeline drives all animation; seeking and frame export work.
- Shots are structured data: camera path, lens, focus, effects, duration.
- Motion is tested, not just stills: cut boundaries, stepped sequences,
  flicker checks, phone layouts.
- Export is a multi-stage pipeline (fixed-time frames, encode, mix audio),
  honestly documented as such — not a magic MP4 button.

## 3. Originality rules (hard requirements)

- Every SKILL.md, schema, template and demo line is written by us, from
  the behaviour above. No upstream file is vendored, renamed or pasted.
- MIT would allow reuse with attribution; we choose not to reuse anyway.
- Record the upstream repo in `docs/repositories.md` following that
  file's rule: only claims a tool actually returned, with the date.
- The pack's `references/source-notes.md` states what was studied, what
  was NOT taken, and that visual/performance claims upstream are untested
  by us.
- A reference photo is an interpretation target, never an accurate 3D
  reconstruction. Skills must say this plainly.

## 4. Pack layout

skills/ghost-cinematics/
  README.md                  pack index: 4 skills, order, when to use
  manifest.json              ghost-inspect style: library, steps, tags
  scene-director/SKILL.md    step 1: brief -> scene plan
  shot-timeline/SKILL.md     step 2: deterministic timeline + shot data
  look-inspector/SKILL.md    step 3: review composition/light/motion/perf
  render-producer/SKILL.md   step 4: frames, export, audio, honest report
  references/
    quality-profiles.md      light / standard / high tiers, device rules
    source-notes.md          upstream study record, non-copying boundary
  templates/
    scene-brief.md           subject, look, mood, constraints, references
    sequence.example.json    one small valid shot-sequence example
    delivery-report.md       passed / failed / not run / blocked

Every SKILL.md uses the Agent Skills header (name = folder name,
description <= 1024 chars saying what AND when, only spec fields) and a
body under 500 lines, in the section order of skills/HOW-TO-USE.md.
CI (.github/workflows/skills-lint.yml) checks this; read it before writing.

## 5. Skill contracts

### scene-director (step 1)
In: a brief or reference image + target repo constraints.
Out: filled templates/scene-brief.md — one hero subject, one environment,
one look, one light direction, shot count, duration, quality profile,
what is explicitly out of scope.
Must: name threejs-3d as the engine skill; refuse feature creep; state
that hidden geometry is invented, not recovered.

### shot-timeline (step 2)
The core contract of the pack:
- One clock. Every animated value is a pure function of timeline t and a
  recorded seed. No Date.now(), no Math.random() inside scene updates,
  no physics accumulation that cannot be re-evaluated at arbitrary t.
- Seeking to t renders exactly the frame t describes; the same t twice
  gives the same frame (determinism test).
- Shots are data: id, start, duration, camera path (from/to or curve),
  lens (fov), focus target, transition in/out, effect overrides.
- Validation: shots tile [0, total] with no gaps or overlaps; durations
  sum to the declared total; every focus target exists in the scene.
- Play / pause / restart / seek exposed on a small window.cinema object
  so browser checks can drive it (mirrors the game pack's window.game
  idea, but this is NOT the game loop contract — cinematics have no
  win/lose state).
- Reduced motion: a static-frame or slow-pan fallback path.

### look-inspector (step 3)
In: a running scene + its brief.
Out: an evidence-based review — screenshots at shot start/middle/end,
one stepped motion sequence per cut, console report, frame-time numbers.
Rubric: composition, silhouette readability, palette discipline, light
direction consistency, material believability at the chosen style,
camera motivation (every move has a reason), phone-width layout.
Rules: observations vs inferences separated; never claims a fix worked
without a new screenshot; caps its own revision loop (max 3 looks,
matching how Ghost Code already reviews web builds).

### render-producer (step 4)
In: a scene that passed look-inspector.
Out: reproducible frames and, where the environment supports it, a video;
plus templates/delivery-report.md filled honestly.
Rules: fixed-timestep frame stepping (never wall-clock capture) for
export; state the real export path used (e.g. MediaRecorder webm vs
frame-sequence + external encode) and its limits; audio only after a
user gesture, and only assets with a recorded licence; if the host
cannot encode video, deliver the frame sequence and say so — never
present a fake export button.

## 6. Milestones

M0  Pack scaffold: README, manifest, references, templates; INDEX.md row
    and docs/repositories.md entry. Lint green. (Prompt 0)
M1  scene-director SKILL.md, full text. (Prompt 1)
M2  shot-timeline SKILL.md + sequence.example.json validated. (Prompt 2)
M3  look-inspector SKILL.md. (Prompt 3)
M4  render-producer SKILL.md. (Prompt 4)
M5  Registration pass: INDEX.md, pack README table, manifest agree;
    PROJECT-INSTRUCTIONS.md mentions the pack; lint green. (Prompt 5)
M6  Original demo in a NEW repo ghost-cinematics-demo: rain-soaked
    motorcycle workshop reveal, 3 shots, ~12 s, light+standard profiles,
    window.cinema controls, determinism + cut-boundary checks, phone
    width pass. Proves the pack end to end. (Prompt 6)

## 7. Testing checklist (demo and any scene built with the pack)

- [ ] Build passes; zero console errors on load.
- [ ] seek(t) twice -> identical frames (pixel or hash compare).
- [ ] Every cut boundary: frame before / at / after, no flash or pop.
- [ ] Shot durations sum to total; validator rejects a bad sequence.
- [ ] Play/pause/restart/seek all work at phone width; controls reachable.
- [ ] Frame-time measured and reported per profile; light profile usable
      on a mid-range phone (report numbers, do not promise a device).
- [ ] Reduced-motion path renders a calm static or slow-pan version.
- [ ] WebGL context loss handled: message + restore, no white screen.
- [ ] Delivery report lists passed / failed / not run / blocked honestly.

## 8. Risks and edge cases

- Determinism breaks silently if any module reads the wall clock or an
  unseeded RNG — the timeline skill must make this a review blocker.
- Heavy post-processing (bloom, DOF, motion blur) tanks phones: quality
  profiles are requirements, not options; light profile has none of them.
- Export capability varies by browser; the skill reports, never assumes.
- A beautiful still can hide bad motion — motion sequences are mandatory
  evidence, not optional.
- Scope creep toward "reconstruct any photo in 3D": explicitly out of
  scope; the pack directs scenes, it does not do photogrammetry.

## 9. Out of scope

Game loop / win-lose states (game pack owns that), engine wiring
(threejs-3d owns that), photogrammetry, server-side render farms,
paid services or keys, upstream code reuse.
