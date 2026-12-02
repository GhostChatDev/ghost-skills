---
name: game-genres
description: "Turn a genre (runner, platformer, match-3, word, tower defense, idle, deckbuilder, racing...) into a first build: loop, three mechanics, engine, skills, window.game fields, checks and traps. When to use it: Turning a genre (2D, 3D, puzzle, word, tower defense, idle, card, racing, rhythm...) into a first build."
license: MIT
metadata:
  library: ghost-game-engine
---
# Skill: Game Genres

## Purpose

Turn "make me a puzzle game" or "a tower defense" into the same kind of
first build every time: the genre's one loop, its three first mechanics, the
engine, the skills to load, the `window.game` fields to expose, the checks that
prove it works, and the traps that usually break it.

A genre is a set of mechanics anyone may use. It is not permission to copy a
named game. Build an **original** game in the genre: your own name, rules
twist, characters, levels, art and sound.

## When to use it

- The person names a genre, a kind of game, or "something like X".
- Right after `game-planning-and-scope`, before `engine-selection`.
- Picking which other skills to load.

## When not to use it

- The game's genre and rules are already written in `PRODUCT.md`: follow that.
- A bug fix inside a finished game.

## Required inputs and prerequisites

- The platform (browser phone, browser desktop, both) and 2D or 3D.
- The person's one-line idea.
- `game-loop-contract`: every genre below adds fields to that `window.game`,
  and every one keeps its four screens.

## Steps

1. Find the genre below. If the idea mixes two, pick the one whose loop the
   player repeats most; the other becomes one mechanic or goes on the "later"
   list.
2. Write the first-build brief from the genre's block: loop, three mechanics,
   how a run ends.
3. Make it original: write one line in `PRODUCT.md` naming the twist that makes
   it its own game, and never use a named game's title, characters, levels,
   art, music or exact look.
4. Pick the art style with `art-styles`.
5. Load the skills the block lists, plus `game-loop-contract` and
   `web-game-testing` always.
6. Add the block's `window.game` fields and write its checks.
7. Platformer, tower defense or match-3 in 2D? Start from that folder in `GhostChatDev/ghost-game-template-2d`
   (`platformer/`, `tower-defense/`, `match3/`): the loop, the genre's checks and a bot that plays it are already
   there. Change the level or waves as text and the bot says whether it can still be won.

## The genres

Each block: **Loop** (what the player repeats) · **First build** (three
mechanics, no more) · **Engine** · **Skills** · **`window.game`** (fields beyond
`screen` and `score`) · **Checks** · **Traps**.

### 2D and arcade

**Endless runner / one-tap arcade**
- Loop: jump or switch lanes to dodge; distance is score.
- First build: one action (tap / Space), obstacles that speed up, a best score.
- Engine: LittleJS or Phaser. 3D lanes: Three.js.
- Skills: `littlejs-small-games` or `phaser-2d`, `animation-and-game-feel`,
  `zzfx-sound-effects`, `procedural-world-generation` (seeded spawns).
- `window.game`: `distance`, `speed`, `best`.
- Checks: a run with no input ends in "over"; holding the action survives
  longer than doing nothing; best survives a reload.
- Traps: speed tied to frame rate; spawns that are impossible to clear; the
  same key both jumps and restarts, so a held key restarts instantly.

**2D platformer**
- Loop: run and jump across gaps to reach the exit.
- First build: run + jump with coyote time and jump buffer, one hazard, one
  exit; three short levels.
- Engine: Phaser (arcade physics, tilemaps).
- Skills: `phaser-2d`, `tilemaps-and-level-design`, `animation-and-game-feel`.
- `window.game`: `level`, `lives`, `player {x, y, onGround}`.
- Checks: the player lands on the ground (not through it); reaching the exit
  sets `level + 1`; falling into a pit costs a life.
- Traps: tunnelling through thin floors at high speed; jumps that feel floaty
  (no gravity boost on the way down); levels wider than a phone with no camera
  follow; no on-screen buttons on touch.

**Top-down shooter / survivors-style auto-attack**
- Loop: move to dodge a swarm; attacks fire by themselves or on a key; pick up
  experience; choose an upgrade.
- First build: movement, one auto-attack, one enemy type that chases, a
  three-choice upgrade screen every N kills.
- Engine: Phaser or LittleJS (2D); Three.js for a 3D arena.
- Skills: `phaser-2d`, `enemy-ai-and-behavior-trees`, `animation-and-game-feel`,
  `zzfx-sound-effects`, `performance-and-accessibility`.
- `window.game`: `hp`, `wave`, `enemies` (count), `kills`, `level`.
- Checks: 10 s of play with fire held throws nothing; enemy count stays under
  the cap; the upgrade screen has buttons and returns to play.
- Traps: removing bullets or enemies while looping over the same array (walk
  it backwards); hundreds of objects created per second with no pool; the
  upgrade screen pauses the game but not the spawner.

**Classic arcade (brick breaker, asteroid field, snake-like, maze chase)**
- Loop: one short, readable rule repeated faster.
- First build: the core rule, a speed-up, lives.
- Engine: LittleJS or a plain canvas; Phaser for more than one screen.
- Skills: `littlejs-small-games`, `retro-sound-effects`, `animation-and-game-feel`.
- `window.game`: `lives`, `level`, `speed`.
- Checks: the core collision scores; losing every life gives "over".
- Traps: copying a famous game's name, layout or sprites (make the twist your
  own); ball tunnelling through bricks at speed; a turn key that can reverse
  into yourself.

### Puzzle and casual

**Match-3 / tile matching**
- Loop: swap two neighbours to make lines of three; matches clear and tiles fall.
- First build: swap, match-and-clear, gravity refill; a move limit and a target.
- Engine: Phaser or PixiJS (or plain DOM for a small grid).
- Skills: `phaser-2d` or `pixijs-rendering`, `animation-and-game-feel`,
  `animejs-motion` (title), `zzfx-sound-effects`.
- `window.game`: `moves`, `target`, `board` (array of strings or numbers).
- Checks: a seeded board has no match at the start; a swap that makes no match
  swaps back and costs no move; a forced match clears and refills.
- Traps: input accepted while tiles still fall (board breaks); a refill that
  leaves no possible move (detect and reshuffle); cascades scored twice.

**Logic grid puzzle (push-block, number merge, sliding tiles, nonogram, sudoku-like)**
- Loop: read the grid, make one move, see the result; solve the level.
- First build: one move rule, undo, five hand-made levels from easy to hard.
- Engine: plain DOM or canvas; Phaser for animation-heavy boards.
- Skills: `tilemaps-and-level-design`, `animation-and-game-feel`.
- `window.game`: `level`, `moves`, `solved` (boolean), `board`.
- Checks: each level has a known solution, replayed by the check until
  `solved` is true; Undo restores the exact previous board; Restart level works.
- Traps: unsolvable generated levels (hand-make or verify each); no undo; levels
  saved by index after their order changed.

**Merge game**
- Loop: combine two equal items into the next tier; space runs out.
- First build: drag to merge, a spawner, a tier ladder of 8.
- Engine: plain DOM, Phaser, or a physics-drop variant with Phaser's Matter.
- Skills: `animation-and-game-feel`, `zzfx-sound-effects`.
- `window.game`: `highestTier`, `free` (empty cells).
- Checks: merging two tier-1 items makes one tier-2; a full board ends the run.
- Traps: drag that does not work on touch; merges that happen twice in one frame.

**Physics puzzle (launch, stack, cut, balance)**
- Loop: aim or place, release, watch physics, try again.
- First build: one launch or drop action, one target type, three levels.
- Engine: Phaser with Matter physics (2D); a physics library only if needed.
- Skills: `phaser-2d`, `animation-and-game-feel`.
- `window.game`: `level`, `shots`, `settled` (boolean).
- Checks: with a fixed seed, the same launch gives the same result; a level is
  won with a known launch.
- Traps: physics stepped by frame time (results differ by device); a level that
  never settles, so the win check never runs.

**Hyper-casual timing game (stack, catch, one-tap precision)**
- Loop: tap at the right moment; perfect timing keeps you going.
- First build: one moving thing, one tap, a perfect-timing bonus.
- Engine: LittleJS or Three.js (low poly stacks).
- Skills: `littlejs-small-games` or `threejs-3d`, `animation-and-game-feel`.
- `window.game`: `streak`, `best`.
- Checks: a tap at the perfect moment scores more than a late one.
- Traps: the first tap on the title also counts as the first move.

### Words, trivia and board

**Word game (daily guess-the-word, anagram, word search, crossword-lite)**
- Loop: type or tap letters to form words; feedback on each guess.
- First build: one board, a word list, per-letter feedback, an on-screen
  keyboard.
- Engine: plain DOM (no game engine needed); a canvas only for effects.
- Skills: `motion-ui` or `animejs-motion` (tile flips), `performance-and-accessibility`.
- `window.game`: `guesses`, `solved`, `seed` (the puzzle number).
- Checks: physical keyboard and on-screen keyboard both type; an invalid word
  is rejected without costing a guess; the day's puzzle is the same after
  reload.
- Traps: colour-only feedback (add a symbol or pattern); word lists with
  offensive words (filter them); a word list under a licence you cannot use;
  copying a famous word game's name, grid size and colour scheme together.

**Trivia / quiz**
- Loop: read a question, pick an answer, see right or wrong.
- First build: 10 questions from a local JSON file, a timer, a results screen.
- Engine: plain DOM.
- Skills: `motion-ui`, `performance-and-accessibility`.
- `window.game`: `question` (index), `correct`, `total`.
- Checks: answering every question reaches "over" with the right count.
- Traps: questions with wrong facts (cite or write your own); answers always
  in the same position.

**Board game (two players, connect lines, capture, race)**
- Loop: take turns making legal moves until someone wins.
- First build: legal moves, win detection, two players on one device; a simple
  computer opponent later.
- Engine: plain DOM or canvas; boardgame.io for rules and online turns.
- Skills: `turn-based-with-boardgameio`, `enemy-ai-and-behavior-trees` (bot).
- `window.game`: `turn`, `winner`, `board`.
- Checks: an illegal move is refused; a scripted sequence of moves wins.
- Traps: win check that misses diagonals or edges; the bot moving during the
  player's turn.

**Card game / deckbuilder**
- Loop: draw a hand, play cards for effects, end the turn; add cards between
  fights.
- First build: 10 cards, energy per turn, one enemy with intents, a pick-1-of-3
  reward.
- Engine: plain DOM plus `motion-ui`/`animejs-motion`; Phaser if heavily animated.
- Skills: `turn-based-with-boardgameio` (optional), `animejs-motion`,
  `enemy-ai-and-behavior-trees`.
- `window.game`: `hand`, `deck`, `discard` (counts), `energy`, `hp`, `enemyHp`.
- Checks: drawing from an empty deck reshuffles the discard; ending a turn runs
  the enemy intent once.
- Traps: card effects written as one giant switch (use a table of effect
  functions); card text that does not match the effect.

### Strategy and management

**Tower defense**
- Loop: place towers on a path, start a wave, enemies walk the path, towers
  shoot, earn gold, place more.
- First build: one path, two tower types, three enemy waves, gold and lives.
- Engine: Phaser (2D) or Three.js (3D low poly or voxel board).
- Skills: `phaser-2d` or `threejs-3d`, `tilemaps-and-level-design`,
  `enemy-ai-and-behavior-trees`, `animation-and-game-feel`.
- `window.game`: `wave`, `gold`, `lives`, `enemies`, `towers`.
- Checks: a tower placed on the path is refused; a wave with no towers costs
  lives and can end the run; a wave with towers kills enemies and pays gold;
  "Next wave" works by tap.
- Traps: towers targeting enemies already removed; waves spawning while the
  previous wave's timer is paused; placement that does not work by touch (use
  tap-to-select then tap-to-place, not drag only); speed-up button that
  breaks the fixed step.

**Idle / clicker / incremental**
- Loop: click or wait to earn; buy upgrades that earn faster.
- First build: one resource, three upgrades with rising prices, offline
  earnings on return.
- Engine: plain DOM.
- Skills: `motion-ui`, `tsparticles` (celebrations), `performance-and-accessibility`.
- `window.game`: `resource`, `perSecond`, `upgrades`.
- Checks: buying an upgrade raises `perSecond`; time away pays offline earnings
  (fake the clock in the check); the save survives a reload.
- Traps: floating-point drift in big numbers (format, and consider BigInt past
  2^53); earnings computed per frame instead of from elapsed time; a save every
  frame.

**Turn-based tactics / auto-battler**
- Loop: position units on a grid, then resolve a turn or a round.
- First build: a small grid, three unit types, one enemy team.
- Engine: plain canvas, Phaser or Three.js (isometric).
- Skills: `turn-based-with-boardgameio`, `enemy-ai-and-behavior-trees`,
  `tilemaps-and-level-design`.
- `window.game`: `turn`, `units` (each side's count), `winner`.
- Checks: the same seed and moves give the same result; a battle always ends.
- Traps: battles that never end (add a round cap); hidden random rolls the
  player cannot read.

**City builder / tycoon / management**
- Loop: place buildings, balance resources, grow.
- First build: a grid, three building types, two resources, one goal.
- Engine: Three.js (low poly, voxel, isometric) or Phaser (2D isometric).
- Skills: `threejs-3d`, `tilemaps-and-level-design`, `art-styles`.
- `window.game`: `money`, `population`, `day`, `buildings`.
- Checks: placing a building costs money; a day tick changes resources by the
  rule.
- Traps: simulation tied to frame rate; a grid unusable at phone width.

**Farming / cozy life sim**
- Loop: plant, wait, harvest, sell, decorate.
- First build: a small plot, three crops that grow over in-game days, a shop.
- Engine: Phaser (2D top-down) or Three.js (low poly / voxel).
- Skills: `phaser-2d` or `threejs-3d`, `tilemaps-and-level-design`,
  `music-and-audio-playback`.
- `window.game`: `day`, `coins`, `crops` (count by stage).
- Checks: a planted crop grows after N days; harvesting pays.
- Traps: growth tied to real time without saying so; no way to speed time in a
  check (add a debug day length like the template's `?round=`).

### 3D

**3D explorer / collect-a-thon**
- Loop: move through a small world, collect things, reach a goal.
- First build: movement, 10 collectables, one gate that opens.
- Engine: Three.js (the `ghost-game-template` is this genre's start).
- Skills: `threejs-3d`, `art-styles`, `animation-and-game-feel`.
- `window.game`: `player {x, y, z}`, `collected`, `total`.
- Checks: walking to a collectable picks it up; the player stays on the ground.
- Traps: a free camera that goes through walls (keep it fixed or on a rail);
  mouse-look as the only control.

**Arcade racing / driving**
- Loop: steer around a track, beat a time or rivals.
- First build: a car, one closed track, a lap timer, three checkpoints.
- Engine: Three.js (low poly).
- Skills: `threejs-3d`, `art-styles`, `animation-and-game-feel`.
- `window.game`: `lap`, `lapTime`, `speed`, `checkpoint`.
- Checks: missing a checkpoint does not count the lap; holding forward
  increases speed.
- Traps: physics by frame time; no touch steering; shortcuts across the track
  (checkpoints in order fix it).

**Atmospheric 3D (walk, light, mild horror)**
- Loop: explore in low light, find clues, reach the exit.
- First build: one small level, fog, a light the player carries, three notes.
- Engine: Three.js.
- Skills: `threejs-3d`, `art-styles` (dark atmospheric), `music-and-audio-playback`,
  `dialogue-and-narrative`.
- `window.game`: `found`, `total`, `player`.
- Checks: each note can be reached and read; the exit opens after all three.
- Traps: scenes too dark on a phone in daylight (offer brightness); flashes
  and jump-scares with no reduced-motion option.

### Rhythm, story and party

**Rhythm game**
- Loop: hit notes on the beat.
- First build: one song made in code (Tone.js), four lanes, hit / miss timing.
- Engine: plain canvas or Phaser; Tone.js owns the clock.
- Skills: `tonejs-music`, `animation-and-game-feel`.
- `window.game`: `combo`, `hits`, `misses`, `songTime`.
- Checks: a note hit inside the window counts; audio can be off and the game
  still plays with visual cues.
- Traps: timing from `requestAnimationFrame` instead of the audio clock;
  copyrighted music.

**Story / visual novel / interactive fiction**
- Loop: read, choose, see the consequence.
- First build: 10 scenes, 3 choices that matter, 2 endings, save and continue.
- Engine: plain DOM, with the script in its own data files (see `dialogue-and-narrative`).
- Skills: `dialogue-and-narrative`, `motion-ui`.
- `window.game`: `node` (current scene id), `flags`.
- Checks: every choice leads to a scene that exists; both endings are reachable.
- Traps: dead-end nodes; text only inside images.

**Local party game (same screen, 2-4 players)**
- Loop: short rounds, each player has one key or one screen zone.
- First build: one mini-round, 2 players, a scoreboard.
- Engine: LittleJS or Phaser.
- Skills: `littlejs-small-games`, `animation-and-game-feel`.
- `window.game`: `round`, `scores` (array).
- Checks: each player's key moves only that player.
- Traps: touch zones too small on a phone; key ghosting with many keys held.

**Online multiplayer (any genre above, real-time)**
- Not a first build. Build the single-player or same-screen version first, then
  read `multiplayer-with-colyseus` (real time) or `turn-based-with-boardgameio`
  (turns). A server you run is required.

## Upstream references

Own rules. Engine and library facts: the skills named in each block and
`docs/repositories.md`.

## Compatibility and licence cautions

- Genres and mechanics are free to use; a specific game's name, characters,
  levels, art, music and trade dress are not. Build original games.
- Word lists, question banks and fonts carry their own licences: record each
  in the game's credits.

## Acceptance criteria and verification

- [ ] `PRODUCT.md` names one genre, three mechanics and the twist that makes it
      original.
- [ ] The genre's `window.game` fields exist and are live.
- [ ] The genre's checks run in a browser and pass, and are recorded.
- [ ] The traps listed for the genre were looked for.

## Known limitations

- These are first builds. Depth (meta progression, level count, balance) comes
  from playing, not from this list.
- A genre not listed here: use the closest block and say which one.
