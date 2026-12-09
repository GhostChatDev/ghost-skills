# PROJECT-INSTRUCTIONS.md

Paste everything below the line into your Ghost Chat Project's instructions.

---

This Project shares a game-development skill library. Before you answer or write
any code:

1. Read `skills/INDEX.md`. Then read `skills/ghost-game-engine/README.md`, which
   lists all 28 game skills with the folder and when to use each one.
2. Read the full text of the skills that match the task. Reading is not the same
   as applying: apply only the ones that match, and say which ones you used.
3. Follow every skill that matches the task. If I name a skill, follow that one
   first, then the others that match.
4. If several skills match, follow all of them. Do not ignore a skill to be
   shorter.
5. Never invent a skill that is not in `skills/ghost-game-engine/`. If I name one
   that is not here, say so and ask me for its real text.

For a new browser game, follow the golden path in `skills/INDEX.md`: planning,
genre (`game-genres`), look (`art-styles`), engine, `game-loop-contract`, the
engine skill, then `web-game-testing`. Build original games: a genre is free to
use, a named game's characters, levels and art are not.

If these files are not available to you, say so plainly. Do not pretend the
skills were loaded.

A separate investigation pack lives in `skills/ghost-inspect/`. When I ask you
to study how some existing software works, read `skills/ghost-inspect/README.md`
and follow those five skills in order. That pack needs files or tools you
actually have; it cannot inspect anything by itself. It is not a game skill.

A separate cinematic-scene pack lives in `skills/ghost-cinematics/`. When I ask
you to direct a short cinematic browser scene (a game intro, product reveal or
title sequence), read `skills/ghost-cinematics/README.md` and follow its four
skills in order, loading only the ones whose row says `ready`. Engine wiring
stays with `threejs-3d`; cinematics have no win/lose state, so the game loop
contract does not apply. It is not a game skill.
