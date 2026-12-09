# Skills index

Read this file first. Then open `skills/ghost-game-engine/README.md`, which is
the index of the 28 game skills, and load **only** the ones that match the task.
If several match, follow all of them.

How to find, read and apply a skill (and why a GitHub link alone does nothing):
[HOW-TO-USE.md](HOW-TO-USE.md).

## The golden path for a new browser game

Same order every time, so every game comes out the same shape:

1. `game-planning-and-scope`: the one-build brief.
2. `game-genres`: the genre's loop, three mechanics, `window.game` fields and checks.
3. `art-styles`: one look, one palette, one material, one light.
4. `engine-selection`: one engine. For 3D, start from `GhostChatDev/ghost-game-template`; for 2D, copy the closest
   folder from `GhostChatDev/ghost-game-template-2d`: `platformer/`, `tower-defense/`, `match3/`, or `phaser/` /
   `littlejs/` for anything else, made with `node tools/new-game.mjs` (own title and save slots; a 3D copy uses
   `node tools/rename.mjs`). All of them follow the game loop contract, have sound and music, install and offline
   play, browser checks (contract, publish, quality), and a playtest bot that proves the game can be won.
5. `game-loop-contract`: title / playing / paused / over, before any gameplay.
6. The engine skill (`phaser-2d`, `littlejs-small-games`, `threejs-3d`, `pixijs-rendering`), then only the
   feature skills the genre block names (sound, AI, tilemaps...).
7. `web-game-testing` and `performance-and-accessibility`: prove it, at phone width, before saying it works.

Every skill lives in `skills/ghost-game-engine/<folder>/SKILL.md`.

| Skill name | Folder | When to use it | Status |
| --- | --- | --- | --- |
| Game Planning and Scope | `game-planning-and-scope/` | Before any game work: define the one loop, the scope and what is left for later. | ready |
| Engine Selection | `engine-selection/` | Choosing one primary engine, or deciding whether a library is even needed. | ready |
| Phaser 2D | `phaser-2d/` | A fuller 2D browser game with scenes, physics and sprites. | ready |
| LittleJS Small Games | `littlejs-small-games/` | A compact, single-file browser game with tiny download size. | ready |
| Three.js 3D | `threejs-3d/` | 3D rendering; game systems still have to be planned and written. | ready |
| PixiJS Rendering | `pixijs-rendering/` | Custom 2D rendering; it is a renderer, not a gameplay engine. | ready |
| Tilemaps and Level Design | `tilemaps-and-level-design/` | Building levels, tilesets and collision layers. | ready |
| Enemy AI and Behavior Trees | `enemy-ai-and-behavior-trees/` | Enemy or NPC behaviour that needs more than a few `if` lines. | ready |
| Dialogue and Narrative | `dialogue-and-narrative/` | Branching dialogue, quest text or narrative scripting. | ready |
| Procedural World Generation | `procedural-world-generation/` | Generated levels, rooms, terrain or loot. | ready |
| Animation and Game Feel | `animation-and-game-feel/` | Making movement, hits and feedback feel right. | ready |
| Retro Sound Effects | `retro-sound-effects/` | Generating small chiptune-style sound effects. | ready |
| Music and Audio Playback | `music-and-audio-playback/` | Playing music and mixing sound in the browser. | ready |
| Multiplayer with Colyseus | `multiplayer-with-colyseus/` | Real-time multiplayer with an authoritative server. | ready |
| Turn-Based with boardgame.io | `turn-based-with-boardgameio/` | Turn-based games with defined moves and phases. | ready |
| Asset Pipeline and Licensing | `asset-pipeline-and-licensing/` | Importing art, fonts or audio, and checking each licence. | ready |
| Web Game Testing | `web-game-testing/` | Pressing every button, checking errors and proving the game runs. | ready |
| Performance and Accessibility | `performance-and-accessibility/` | Frame budget, load size, input alternatives and readable UI. | ready |
| Release and Documentation | `release-and-documentation/` | Writing the README, controls, credits and store facts. | ready |
| Unity and Desktop Tool Boundaries | `unity-and-desktop-tool-boundaries/` | Unity, desktop editors and build actions: what needs what environment. | ready |
| ZzFX Sound Effects | `zzfx-sound-effects/` | Generated sound effects from one array: presets, mute, volume, no audio files. | ready |
| Tone.js Music | `tonejs-music/` | Music and loops written in code with a transport, synths and scheduling. | ready |
| Motion Interface Animation | `motion-ui/` | Menus, screens and HUD motion in a React/Vue app, with reduced-motion support. | ready |
| Anime.js Timelines and Titles | `animejs-motion/` | Title screens, staggered entrances, SVG line drawing, sequenced intros. | ready |
| tsParticles | `tsparticles/` | Ambient backgrounds, weather, confetti — with a particle-count limit. | ready |
| Game Loop Contract | `game-loop-contract/` | Every browser game: the four screens, button words, `window.game`, pause, restart and save that the checks rely on. | ready |
| Game Genres | `game-genres/` | Turning a genre (2D, 3D, puzzle, word, tower defense, idle, card, racing, rhythm...) into a first build. | ready |
| Art Styles | `art-styles/` | Building one consistent look in code: low poly, voxel, toon, pixel art, neon, isometric and more. | ready |

## Ghost Inspect (investigation skills)

A separate pack, not game skills. Read `skills/ghost-inspect/README.md` first, then
use the skills in order, and stop after any step that answers the question. Its machine-readable
list is `skills/ghost-inspect/manifest.json`. It cannot inspect anything by
itself: it needs a host that supplies files or tools.

| Skill | Folder | When to use it | Status |
| --- | --- | --- | --- |
| Target Router | `ghost-inspect/target-router/` | Start of any investigation: fix the question, target, authorisation, mode and method. | ready |
| Feature Investigator | `ghost-inspect/feature-investigator/` | Trace one bounded feature and write evidence records. | ready |
| Evidence Reporter | `ghost-inspect/evidence-reporter/` | Turn evidence records into a report: observations, inferences, unknowns. | ready |
| Implementation Planner | `ghost-inspect/implementation-planner/` | Plan your own original build from supported behaviour. | ready |
| Verification Reviewer | `ghost-inspect/verification-reviewer/` | Report which checks passed, failed, did not run or were blocked. | ready |

`ready` means the rules are written in full. To add a skill, add a folder with a
`SKILL.md`, add its row here and to `skills/ghost-game-engine/manifest.json`, and
set the status to `ready`. Do not invent rules for a skill that has no text.

## Ghost Cinematics (cinematic scene skills)

A separate pack, not game skills. Read `skills/ghost-cinematics/README.md` first,
then use the skills in order: brief, timeline, look review, render. Its
machine-readable list is `skills/ghost-cinematics/manifest.json`. Engine wiring
stays with `threejs-3d`; cinematics have no win/lose state, so the game loop
contract does not apply. `shot-timeline`, `look-inspector` and
`render-producer` are `ready`; `scene-director` is `planned` — do not load a
skill until its row says `ready`. The shared references and templates in the pack are
usable now.

| Skill | Folder | When to use it | Status |
| --- | --- | --- | --- |
| Scene Director | `ghost-cinematics/scene-director/` | Turn a brief or reference image into one scene plan: subject, look, light, shots, duration, quality profile. | planned |
| Shot Timeline | `ghost-cinematics/shot-timeline/` | Build one deterministic clock and shot data: exact seeking, gapless shots, `window.cinema` controls. | ready |
| Look Inspector | `ghost-cinematics/look-inspector/` | Review a running scene against its brief with screenshots and stepped motion evidence, max 3 looks. | ready |
| Render Producer | `ghost-cinematics/render-producer/` | Produce reproducible fixed-timestep frames and, where supported, a webm; honest export path and delivery report. | ready |

`planned` means the rules are not written yet. A row turns `ready` only when its
`SKILL.md` exists and its manifest entry is updated in the same change.
