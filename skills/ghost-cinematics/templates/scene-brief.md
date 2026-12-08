# Scene brief

Fill every field before any scene code is written. One hero subject, one
environment, one look, one light direction. Anything not named here is out
of scope. Delete the guidance lines when filling; keep every heading.

## Identity

- **Scene title:** (original working title)
- **Purpose:** (game intro / product reveal / world preview / title sequence)
- **Target repo and engine skill:** (repo; engine wiring follows
  `skills/ghost-game-engine/threejs-3d/SKILL.md`)
- **Date / owner:**

## Subject and environment

- **Hero subject:** (the ONE thing the camera cares about; describe shape,
  scale, material in plain words)
- **Environment:** (the ONE place it sits in; ground, backdrop, props that
  support the subject — nothing else)
- **What the viewer should feel in one sentence:**

## Look and light

- **Look:** (one style: low poly / voxel / stylised-realistic / flat-shaded…
  with a small palette, as hex values)
- **Light direction:** (one key light: where it comes from, warm or cool,
  time of day; one fill at most)
- **Mood words:** (2–3, e.g. rain-soaked, quiet, industrial)

## Shots and timing

- **Shot count:** (small: 2–4 for a first build)
- **Total duration:** (seconds; shot durations must sum to this)
- **Shot sketch:** (one line per shot: what the camera does and WHY —
  every move needs a reason)

## Quality profiles

- **Profile per device class:** (e.g. light on phones, standard on desktop;
  see `references/quality-profiles.md` — profiles are requirements)
- **Reduced-motion fallback:** (static frame or slow pan; name which)

## References

- **Reference images:** (paths or links; each is an INTERPRETATION TARGET.
  Hidden geometry is invented, not recovered. No photo is reconstructed
  exactly, and no reference may be a copied brand, character or artwork.)
- **Upstream study record:** `references/source-notes.md` (ideas only;
  nothing copied)

## Explicitly out of scope

- (list what this scene will NOT do: extra subjects, gameplay, win/lose
  states, photogrammetry, audio unless named above, extra shots…)

## Acceptance (what finished looks like)

- [ ] Build passes; zero console errors on load.
- [ ] seek(t) twice gives identical frames.
- [ ] Cut boundaries show no flash or pop.
- [ ] Shot durations sum to the declared total.
- [ ] Controls work at phone width.
- [ ] Frame times measured and reported per profile.
- [ ] Reduced-motion path renders.
- [ ] Delivery report filled honestly.
