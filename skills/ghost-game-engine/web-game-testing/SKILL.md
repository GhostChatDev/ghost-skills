---
name: web-game-testing
description: "Prove a browser game builds, loads, reacts to every control and keeps saved data. When to use it: Pressing every button, checking errors and proving the game runs."
license: MIT
metadata:
  library: ghost-game-engine
---
# Skill: Web game testing

## Purpose

Prove a browser game works: it builds, the page loads with no uncaught error,
every control does something, and saved data survives a refresh.

## When to use it

- Before every commit to a web game.
- When a change touches input, saving, scaling or the game loop.
- Before a release build.

## When not to use it

- The game is desktop or engine-editor only: test it in the engine, and say so.

## Required inputs and prerequisites

- A build command and a run command for the project.
- The list of controls and the list of screens.
- The repository's own check (a workflow, or Ghost Code's browser check). Do not
  add a second check file that tests the same thing.

## Steps

0. Make the game checkable first: follow `game-loop-contract` (four screens,
   button words, a live `window.game`). A check that reads `window.game.score`
   is exact; a check that guesses from pixels is not.
1. Read the project's own test and check setup first; use it, do not replace it.
2. Build, then load the page and watch the console for uncaught errors.
3. Check the first screen renders in a few seconds on slow software WebGL.
4. Press every control: keys, mouse, and on-screen buttons at phone width.
5. Check the game loop keeps running: frames advance, the score changes.
6. Add or change data, then refresh and check it is still there.
7. Check 390, 820 and 1280 px wide: no sideways scrolling, targets at least 44
   px.
8. Test the failure paths: a missing asset, audio blocked, a save with a bad
   version.
9. Record what was run and what was not. A check that never ran is not a pass.
10. For each rule you add, add a break case: remove the rule in a copy of the
    game and prove its check goes red (`ghost-game-template/tests/break.check.mjs`
    does this). A check that never fails proves nothing.
11. Add a playtest bot: a function that reads `window.game` and presses real keys, called by the game before every
    fixed step (`globalThis.ghostBot?.()`), so it plays the same on a slow CI machine. Require that it reaches the
    goal (finishes the level, holds the waves) and that a player who does nothing does not; print a balance table
    (score, lives, hits, time). `ghost-game-template-2d/tests/lib.mjs` runs one; `tests/bots/` has five examples.
    A level the bot cannot finish is a level to fix, not a check to loosen.
12. Run the quality check before calling a game done (`tests/quality.check.mjs` in the Ghost templates):
    axe-core on every screen with no serious or critical violation, keyboard-only play with a visible focus ring,
    reduced motion, the first visit's download under 1.5 MB gzip, no main-thread freeze of 250 ms or more while
    playing, and a JS heap that stays flat over a minute of play and restarts (a leak shows up as growth).
13. Know what the Ghost Screenshots play test does to a game (Start by name,
    10 s of Space and arrows or canvas taps, a soft-lock check): it is written
    out in `game-loop-contract`. Pass it on purpose, not by luck.

## Code example: a check that reads the game, not the pixels

Copy the pattern from `GhostChatDev/ghost-game-template/tests/base.check.mjs`
when the repository has no check yet. The core of it:

```js
// node tests/game.check.mjs  (needs: npm install --no-save playwright@<pinned version>)
import { chromium } from "playwright";
const browser = await chromium.launch({ args: ["--use-angle=swiftshader", "--enable-unsafe-swiftshader"] });
const page = await (await browser.newContext({ viewport: { width: 390, height: 844 }, hasTouch: true })).newPage();
const errors = [];
page.on("pageerror", (e) => errors.push(e.message));
await page.goto(URL);                                         // served over http, never file://
await page.waitForFunction(() => window.game?.ready === true);
await page.getByRole("button", { name: "Play", exact: true }).tap();
await page.waitForFunction(() => window.game.screen === "playing");
await page.keyboard.down("Space"); await page.waitForTimeout(3000); await page.keyboard.up("Space");
const g = await page.evaluate(() => ({ screen: window.game.screen, score: window.game.score }));
console.log(errors.length === 0 ? "PASS" : "FAIL", g, errors);
```

Use the software-WebGL flags above in CI and sandboxes; a check without them
can fail only because there is no graphics card.

## Upstream references

Engine docs for building (Phaser, PixiJS, Three.js, LittleJS). Ghost Code's own
browser check is the test in this workspace; its rules are in the task
instructions, not here.

## Compatibility and licence cautions

Do not add browser test frameworks, Playwright or jsdom when the repository
already has a check. A new test dependency needs a stated reason and its licence
recorded.

## Acceptance criteria and verification

- Build passes, page loads, no uncaught error.
- Every control changes something visible.
- Start (tap and click), Pause, Resume and Play again change `window.game.screen`.
- Added data survives a refresh (or the game has nothing to add).
- No sideways scroll at 390 px wide.

## Known limitations

- A headless browser cannot judge feel, fun or difficulty.
- Software rendering is slower than a real graphics card; a slow first frame in
  the check may not happen for players.
