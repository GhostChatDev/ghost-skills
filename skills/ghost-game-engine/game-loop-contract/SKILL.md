---
name: game-loop-contract
description: "Give every browser game the same screens, button words, window.game state, pause and restart, so the same checks pass in any engine. When to use it: Every browser game: the four screens, button words, window.game, pause, restart and save that the checks rely on."
license: MIT
metadata:
  library: ghost-game-engine
---
# Skill: Game Loop Contract

## Purpose

Give every browser game the same skeleton, whatever the engine: four screens,
buttons with fixed words, a `window.game` object that shows the real state, a
pause that really stops the rules, and a restart that really resets. The same
skeleton means the same checks pass every time, and the Ghost Screenshots play
test can tell whether the game works.

`GhostChatDev/ghost-game-template` already follows this contract (three.js). This
skill is how to follow it in Phaser, LittleJS, PixiJS, a plain canvas, or any
other engine.

## When to use it

- Every new browser game, in every genre, before the first gameplay feature.
- A game fails "Start did nothing", "soft-locked" or "button does nothing" in the
  Ghost Screenshots check.
- Adding pause, game over, restart or saving to a game that lacks them.

## When not to use it

- The target repository already has its own screen system and checks that pass:
  keep it, and add only the `window.game` fields it lacks.
- Desktop or engine-editor games (Unity, Godot editor): see
  `unity-and-desktop-tool-boundaries`.

## Required inputs and prerequisites

- `PRODUCT.md` with the core loop, how a run ends, and what is saved.
- The engine, chosen with `engine-selection`.
- The genre from `game-genres` (it names which `window.game` fields to add).

## The contract

1. **Screens.** One variable, `screen`, is one of `"title"`, `"playing"`,
   `"paused"`, `"over"` (add `"won"`, `"level-complete"`, `"shop"` and so on if
   the genre needs them). Only one function changes it.
2. **Buttons, with these words.** Every screen has a visible button out of it:
   - title: **Play** (or Start / New game)
   - playing: **Pause**
   - paused: **Resume**
   - over: **Play again** (or Restart / Try again)
   - a between-levels screen: **Next** or **Continue**
   The Ghost Screenshots play test finds buttons by these words (see below).
   Use real `<button>` elements in HTML over the canvas, not shapes drawn inside
   the canvas: a drawn button has no name, no focus and no screen-reader text.
3. **Every input path.** Each button works with a tap, a click and the keyboard.
   Playing works with keys (arrows / WASD, Space or Enter for the main action)
   *and* with touch (tap, drag or on-screen buttons at least 44 px).
4. **Rules run only while playing.** All game rules live in one `step(dt)`
   called at a fixed step (or with a capped delta) only when
   `screen === "playing"`. Paused means the rules stop; drawing may continue.
5. **A hidden tab pauses.** On `visibilitychange` with `document.hidden`, a
   playing game goes to `"paused"`. Nothing un-pauses without the player.
6. **Restart is a clean run.** One `startRun()` resets everything a run changes:
   score, lives, time, level, positions, enemies, timers, the random seed, and
   any listeners or tweens the run created. Play again twice in a row gives the
   same start.
7. **Saving.** One `state` object goes through `save()` / `load()` in
   `localStorage` under a versioned key (`mygame-save-v1`). Wrap both in
   `try/catch`; a bad or old save falls back to an empty state and never throws.
8. **`window.game`, read-only.** Expose the real state for checks:

   ```js
   Object.defineProperty(window, "game", {
     configurable: false,
     value: Object.freeze({
       get screen() { return screen; },   // required
       get score() { return score; },     // required (0 if the genre has none)
       get level() { return level; },     // when the game has levels or waves
       get ready() { return ready; },     // true after the first frame drew
       get frames() { return frames; },
       // + the genre's fields from game-genres, e.g. lives, wave, gold, moves
     }),
   });
   ```

   Getters, not copies: the value must be live. Add fields, never rename one.
   It is debug output: the game never reads it back.
9. **Sound, with a way out.** Sound starts only after the first tap or key, a
   **Sound** button on the title and pause screens plus the **M** key mute it,
   the choice is saved, and a hidden tab silences it. Every Ghost template ships
   this as `src/sound.js` (ZzFX effects, no audio files) with `window.game.muted`,
   `.sounds` (effects played) and `.soundLevels` for the checks, plus music that
   plays only while playing (a **Music** button; M mutes both); see
   `zzfx-sound-effects`. The Sound button is not a Start button: keep "Play"
   first on the title screen.

## What the Ghost Screenshots play test does to a game

Read from `.github/workflows/ghost-screenshots.yml` in `ghost-game-template`
(the newest copy). Older copies in other repositories lack some steps.

- A page counts as a game when a `<canvas>` is larger than 40,000 px²
  (200 × 200).
- It reads `window.game.screen` (or `.state`), `.level` and `.score` before and
  after pressing Start. A `window.game` with none of the three tells it nothing.
- It presses the first visible button whose name starts with **start**,
  **play**, **new game** or **begin**: a tap on the phone view (390 × 844), a
  click on desktop (1280 × 800). Then up to three briefing buttons starting with
  deploy, launch, go, ready, confirm, ok, fight, enter, let's go, continue or
  next. If the Start button is still visible, `window.game` did not change and
  the page text did not change: **fail, "Start button did nothing".**
- No Start button: it presses Enter and Space.
- It plays for 10 seconds: on desktop it holds **Space** and taps **ArrowLeft**
  / **ArrowRight**; on the phone it taps the lower part of the canvas. It
  presses any visible next / continue / level / restart / play again / try
  again button. **Any uncaught error fails.**
- Soft-lock check: if the screen is still, it tries Enter, Space, the arrows,
  z, x and a tap; if nothing changes and no Restart / Play again button helps:
  **fail, "soft-locked".** If `window.game.screen` contains over, dead, lost,
  ended or fail, a visible Restart / Play again button must exist and must
  leave that screen.
- Every visible button on the first screen is pressed once; a button that
  changes nothing fails.

So: name buttons with those words, keep `window.game.screen` honest, accept
Space and the arrows, accept taps on the canvas, and never throw.

## Steps

1. Build the four screens and their buttons before any gameplay. Check each
   button by hand: tap, click, Enter.
2. Add `window.game` with `screen` and `score` on the first commit.
3. Put the placeholder goal in `step(dt)`, then replace it with the genre's loop.
4. Add the visibility pause and the save, then the genre's fields.
5. Write one browser check per rule (see `web-game-testing`) that reads
   `window.game`, never pixels alone.

## Code examples

### Phaser: screens as scenes, one source of truth

```js
let screen = "title";
const setScreen = (s) => { screen = s; ui.render(s); }; // ui = the HTML overlay
class Play extends Phaser.Scene {
  constructor() { super("play"); }
  create() { startRun(this); }
  update(_t, delta) {
    if (screen !== "playing") return;          // rules stop when paused
    step(Math.min(delta, 50) / 1000);
  }
}
document.addEventListener("visibilitychange", () => {
  if (document.hidden && screen === "playing") { setScreen("paused"); game.scene.pause("play"); }
});
```

### LittleJS: gate the update

```js
function gameUpdate() {
  if (screen !== "playing") return;
  // rules here
}
```

### HTML overlay used by every engine

```html
<section id="screen-title" class="screen"><h1>Game name</h1><button data-action="play">Play</button></section>
<button id="pause-btn" data-action="pause" hidden>Pause</button>
<section id="screen-paused" class="screen" hidden><button data-action="resume">Resume</button></section>
<section id="screen-over" class="screen" hidden><p id="final"></p><button data-action="again">Play again</button></section>
```

## Common mistakes

1. Start drawn inside the canvas: the check cannot find it, and a screen reader
   cannot either.
2. A "Tap to start" that listens only to `keydown`: phones never start.
3. `window.game` holding copies made once (`{ score: 0 }`), so it never changes:
   the check calls Start dead. Use getters.
4. Pause that hides the HUD but lets timers, spawners or tweens run on.
5. Restart that resets the score but not the enemy array, the timers or the
   seed: the second run starts half-played.
6. Game over with no button: the soft-lock check fails, and so does the player.
7. A run that can never end (no lose and no win): the over screen is untested.

## Acceptance criteria and verification

- [ ] `window.game.screen` is `"title"` on load and `"playing"` after Play, by
      tap and by click.
- [ ] Pause freezes time and positions for one second while frames advance;
      Resume continues.
- [ ] A hidden tab pauses.
- [ ] The run can end; the over screen has Play again; Play again gives
      `score === 0` and a fresh run.
- [ ] Space and the arrow keys, and taps on the canvas, do something while
      playing (or are harmlessly ignored) and never throw.
- [ ] The saved data survives a reload, and a corrupt save does not throw.
- [ ] Sound plays in a run, M and the Sound button mute it (nothing plays), the
      choice survives a reload, and every effect peaks well below clipping.

## Upstream references

Own rules, written from the Ghost Screenshots workflow and
`GhostChatDev/ghost-game-template` (`src/main.js`, `tests/base.check.mjs`).

## Compatibility and licence cautions

No library, no dependency. Works with any engine.

## Known limitations

- The Ghost Screenshots facts above were read on 2026-12-01 from the newest copy
  of the workflow. On 2026-12-02 every GhostChatDev repository was brought to that
  same copy; Ghost Code can update it later, so read the one in the target
  repository before relying on a detail.
- Ready-made examples of this contract: `ghost-game-template` (three.js),
  `ghost-game-template-2d` (Phaser, LittleJS) and `ghost-blender-lab` `play.html`.
- The contract proves the game can be started, paused, ended and restarted. It
  does not prove it is fun.
