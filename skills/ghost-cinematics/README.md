# Ghost Cinematics

Four portable skills for directing short cinematic browser scenes with three.js:
game intros, product reveals, world previews and title sequences. A scene brief
in, a directed shot sequence out, with evidence that it looks and runs right.
Markdown and JSON only — nothing here runs by itself.

**Status: steps 2, 3 and 4 are ready.** `shot-timeline`, `look-inspector` and
`render-producer` have their full rules in [shot-timeline/SKILL.md](shot-timeline/SKILL.md),
[look-inspector/SKILL.md](look-inspector/SKILL.md) and
[render-producer/SKILL.md](render-producer/SKILL.md); `scene-director` is
`planned` — do not load it until its row says `ready`.
The shared references and templates below are usable now.

This is not a game pack and not an engine skill. Engine wiring stays in
[../ghost-game-engine/threejs-3d/SKILL.md](../ghost-game-engine/threejs-3d/SKILL.md);
this pack references it. Cinematics have no win/lose state — the game loop
contract does not apply here.

## The skills

| Step | Skill | Status | Use it to |
| --- | --- | --- | --- |
| 1 | `scene-director` | planned | Turn a brief or reference image into one scene plan: subject, environment, look, light, shot count, duration, quality profile, out of scope. |
| 2 | [`shot-timeline`](shot-timeline/SKILL.md) | ready | Build one deterministic clock and shot data: seeking to t always renders the frame t describes; shots tile the timeline with no gaps. |
| 3 | [`look-inspector`](look-inspector/SKILL.md) | ready | Review a running scene against its brief with screenshots and stepped motion evidence, capped at 3 looks. |
| 4 | [`render-producer`](render-producer/SKILL.md) | ready | Produce reproducible frames and, where supported, a video — with an honest delivery report. |

Run them in order. The machine-readable list is [manifest.json](manifest.json).
The four ids are identical here, in the manifest and in
[../INDEX.md](../INDEX.md).

## Shared files

- [references/quality-profiles.md](references/quality-profiles.md): light /
  standard / high tiers and device rules. Profiles are requirements, not options.
- [references/source-notes.md](references/source-notes.md): what was studied
  upstream, what was not taken, and which claims are untested by us.
- Templates: [scene-brief](templates/scene-brief.md),
  [sequence.example.json](templates/sequence.example.json),
  [delivery-report](templates/delivery-report.md).
- Project brief: [../../docs/plans/ghost-cinematics-brief.md](../../docs/plans/ghost-cinematics-brief.md).
- Upstream source record: [../../docs/repositories.md](../../docs/repositories.md).

## Originality

Every skill, schema and template in this pack is written by us. No upstream file
is vendored, renamed or pasted. A reference photo is an interpretation target,
never an accurate 3D reconstruction: hidden geometry is invented, not recovered.

## Using the pack

Selecting this repository in a session is not a global install; an agent sees it
only for that session. Nothing here registers itself as a Ghost Chat Skill.
To use the pack in another project, copy the folder by hand and record the source
in the target's own instructions — see [../HOW-TO-USE.md](../HOW-TO-USE.md).
