# What was checked, and what was not

Plain record. If it is not listed here as run, it was not run.

## Read by hand

- Every upstream repository in `docs/repositories.md`: name, licence, archived
  state and description read from the GitHub API at the time recorded there.
  Rows the API could not be read for are marked `not read`; on 2026-11-25 a
  later attempt from the sandbox failed with `curl_http:000` / a JSON parse
  error (the sandbox has no network), so those rows stay unconfirmed.
- `skills/ghost-game-engine/README.md` was a copy of the root `README.md` until
  commit `10d6b68`; it was then rebuilt as the 20-skill index and re-read on the
  branch afterwards to confirm the new text had landed.
- `README.md`, `AGENTS.md`, `PROJECT-INSTRUCTIONS.md`, `skills/INDEX.md`,
  `skills/ghost-game-engine/README.md`: read after writing.
- The 20 skills under `skills/ghost-game-engine/`: each has a purpose, when to
  use it, prerequisites, steps, references, licence cautions, acceptance
  criteria and known limitations. Checked on 2026-11-25 by searching the branch
  itself (not a sandbox copy) for each required heading. Every heading was found
  in **20 of 20** files: `## When to use it`, `## Required inputs and
  prerequisites`, `## Steps`, `## Upstream references`, `## Compatibility and
  licence cautions`, `## Acceptance criteria and verification`,
  `## Known limitations`. No validation script is kept in this repository
  because a script file makes the Screenshots check treat the repository as a
  website; see `docs/checks.md`.
- `skills/` now holds the game library only. On 2026-11-25 the user asked for
  `clear-writer`, `explain-like-im-new`, `marketing-copy`, `planner`,
  `social-media`, `MISSING.md`, `ghost-skills-project/` and
  `project/PROJECT-BUNDLE.md` to be deleted; they are gone (commit `7c4c4c9`).
  Any mention of them above or below is history, not the current tree.
- `manifest.json` and `skills/INDEX.md`: each `ready` row names a folder that
  exists, and each folder has a `SKILL.md`. The Ghost Game Engine row points at
  `skills/ghost-game-engine/README.md`, which links a `SKILL.md` one folder
  down for each of its 20 skills.
- `phaser-2d` and `littlejs-small-games` were re-read on 2026-11-25 (lines 38-50)
  after an earlier reviewer report said they carried a `## Rules` heading instead
  of `## Steps`. On the branch they carry `## Compatibility and licence cautions`
  and `## Acceptance criteria and verification`; the earlier heading search found
  `## Steps` in both. The report was about a stale sandbox copy.
- `docs/adoption.md` was read through on 2026-11-25. An earlier reviewer report
  said it pointed at a `game-skills/` folder that does not exist. A search of the
  branch for `game-skills/` returned **no matches**, so that is no longer true.
- `README.md` was read through on 2026-11-25: it lists the game library, the
  manifest and every doc, and says a repo is not auto-loaded, a Project is
  shared, the Skills toggle still allows 5 on, and Ghost Code never merges.
- `docs/repositories.md`: on 2026-11-25 the API reads recorded earlier were
  extended with licence answers for `annulusgames/LitMotion` (MIT),
  `CoderGamester/mcp-unity` (MIT), `boardgameio/boardgame.io` (MIT) and
  `colyseus/colyseus` (200, fields not kept). Every row now either carries a
  read value or says `not read`, and `Syomus/ProceduralToolkit` says the API
  answered "Too many API requests" rather than pretending it was checked.
## Not checked

- **No human reviewed the skill text.** The rules are the person's own words.
- **No agent was run against this library.** Nothing proves an agent obeys
  `AGENTS.md` yet.
- **The automatic check is Skills Lint** (`.github/workflows/skills-lint.yml`)
  plus Workflow Security. It checks structure and metadata, not meaning: the
  plain-words, licence and no-invented-rules items in `docs/checks.md` are still
  done by reading.

## This library has no code, so no code check runs

The person asked for Markdown only: no app, no website, no `package.json`.
`docs/checks.md` is the manual checklist for that reason.

This repository used to carry `.github/workflows/ghost-screenshots.yml`, which
Ghost Code writes and keeps for web apps. Its first step sorted a commit into
three kinds:

- asks for a real browser (an app or page): `package.json`, or database changes
- a page to serve: `index.html`, or any `.html` / `.js` / `.mjs` / `.css` file
- documents only: nothing above, so nothing to photograph and the check passes

**Removed on 2026-12-03** (commit `06d9fff`, approved by the person): this is a
documents repository with nothing to photograph, so the workflow was deleted
from the branch rather than kept as a passing no-op. The checks that still run
on every commit are **Skills Lint** and **Workflow Security**; both are listed
in `docs/checks.md`. The history below is kept because it explains why no script
of any kind may be added here.

A `.mjs` file here (a validation script) made this repository look like a
website. The check then served it, found no `index.html`, and failed with
`FAIL: no index.html found`. The script and its tests are gone; the checks they
made are the manual list in `docs/checks.md`. A `.py` builder (`project/_build.py`)
brought the same failure back on commit `284d3e4`; it was deleted on `586406e`
and the check passed. `project/PROJECT-BUNDLE.md` was generated by that builder
before it was deleted, and is kept as text. Anything JavaScript, Python or a page
would bring the failure back, so keep this repository Markdown only.

## 9. What the last run actually confirmed

Read from the branch on 2026-11-25, not from memory:

- **20 of 20** game skills carry `## Upstream references` (or `## Source`) once
  and `## Steps` (or `## Rules`) once. Only `engine-selection` and
  `game-planning-and-scope` hold two reference headings; both are intended
  (a source list plus a "read the row" note), so no file changed.
- `skills/INDEX.md` has a row for every folder under `skills/`: the 5 writing
  skills and one row for the 20-skill Ghost Game Engine library. `skill-06` to
  `skill-13` are gone.
- `docs/adoption.md` no longer mentions `game-skills/`. The only two matches for
  that string are in this file, describing the earlier fault.
- `project/PROJECT-BUNDLE.md` is 73,525 bytes, 1,732 lines: the Project
  instructions followed by the 5 writing skills and the 20 game skills.
- `docs/repositories.md` holds a licence cell for every source in the manifest:
  Phaser MIT, three.js MIT, PixiJS MIT, LittleJS MIT, jsfxr Unlicense, Howler
  MIT, melonJS MIT, Colyseus MIT, boardgame.io MIT, Blockbench GPL-3.0,
  mcp-unity MIT, Krita GPL-3.0, Unity-MCP Apache-2.0. Cells still marked
  `not read` (Yarn Spinner, fluid-behavior-tree, ProceduralToolkit, LitMotion
  branch, game-ci/unity-builder) say so in the file and in the skills that use
  them.

## Ghost Inspect pack (`skills/ghost-inspect/`)

- Every file of the pack was read after writing it: `README.md`, the five
  `SKILL.md` files, the three files in `references/`, the five in `templates/`,
  `examples/synthetic-walkthrough.md` and `manifest.json`.
- The two upstream sources were read on 2026-12-03 from the build sandbox with
  `curl`; what answered, what did not, and the facts taken are in
  `docs/ghost-inspect-research.md`. `agentskills.io` and `rea.tools` did not
  resolve from the sandbox, so the specification was read from its source file in
  the `agentskills/agentskills` repository instead, and REA's own docs were not
  read at all. REA is not installed and is not a dependency.
- No model was run against the pack, and no claim of cross-model compatibility
  is made anywhere in it.
- The pack is Markdown and JSON only; no script, dependency, workflow or
  installer change came with it.
- Structure was checked once, by hand, in the build sandbox with a throwaway
  `python3` command (no file added, nothing installed). Result on 2026-12-03:
  every `.json` file parses; every `path` in `manifest.json` exists; every
  relative link in the pack's Markdown resolves; each `SKILL.md` has frontmatter
  whose `name` equals its folder and a `description`. That was a manual command,
  not a repository check. The checks that run on every commit are Skills Lint and
  Workflow Security; neither reads the pack's links or manifest.
- Not run: any model against the pack, any inspection tool, any REA install.
