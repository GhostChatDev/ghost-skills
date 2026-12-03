---
name: target-router
description: "Start a software investigation: pick the target, one question, the operating mode and the method, and check authorisation and tools. When to use it: before any look inside software you did not write, or when the person asks how a feature of some app, library or file works."
metadata:
  library: ghost-inspect
---
# Skill: Target Router

## Purpose

Turn "look into this software" into one bounded question with a named target, a
checked permission, a checked set of tools and a chosen method. Nothing is
inspected in this step.

## When to use it

- The person names a repository, package, file, app or document and asks how it
  works, or how one feature of it works.
- Another Ghost Inspect skill was asked to start and there is no brief yet.

## When not to use it

- A brief already exists and is complete: go to `../feature-investigator/SKILL.md`.
- The task is to build a game: use the game skills in `../../ghost-game-engine/README.md`.
- The task is to debug the person's own running code: ordinary debugging, not this pack.

## Steps

1. Read [../references/safety-boundaries.md](../references/safety-boundaries.md).
2. Copy [../templates/investigation-brief.md](../templates/investigation-brief.md) and fill it in.
3. **One question.** If the request holds several, pick the first and list the rest as
   later questions. Say the question back in one plain sentence.
4. **Name the target.** Write its version, commit or hash, or `unknown`. Never guess one.
5. **Authorisation.** Record who owns the target or which licence or permission
   applies. If it is unclear, ask the person one question. If the person cannot
   show a legitimate basis, or the aim is to get around access control, steal
   data or defeat a licence, stop and say so.
6. **Check the tools, do not assume them.** Use
   [../references/tool-capabilities.md](../references/tool-capabilities.md). Try the
   cheapest safe call (for example, list one folder) and record `available`,
   `not available` or `not checked` for each capability. Never claim access to
   local files you were not given.
7. **Pick the mode:** evidence-only, tool-assisted or autonomous. Choose the lowest
   mode that can answer the question.
8. **Pick the method.**
   - Source repository: ordinary reading and searching of its files.
   - Packaged or compiled artifact: specialised analysis only when a tool for it is
     confirmed available. Otherwise ask for evidence the person can supply
     (an excerpt, a tool's output) and use evidence-only mode.
   - Documentation only: read it and report only what it says.
9. **If blocked,** name the exact missing input or capability and what the person can
   supply. Do not substitute a guess.
10. Set limits: files in scope, approved commands (exact text, or none), stop
    conditions and a step limit for autonomous mode.
11. Hand over the finished brief to `../feature-investigator/SKILL.md`, or report
    `blocked`.

## Output

The filled investigation brief. State the mode in its first lines. In evidence-only
mode, write "No live inspection was performed."
