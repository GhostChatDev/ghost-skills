# Investigation brief

Filled in by `target-router`. Copy this file, fill every line, write `unknown` where
you do not know. Do not delete a line.

## 1. Question

One question, one bounded feature. Example shape: "How does <feature> in <target>
turn <input> into <output>?"

- Question:
- Why it is asked (the goal):
- Out of scope:

## 2. Target

- Name:
- Version, commit or hash: (unknown if not given)
- Kind: source repository / packaged or compiled artifact / documentation only / other
- Where it came from:

## 3. Authorisation

- Who owns it, or what permission or open-source licence applies:
- Evidence of that (a statement from the person counts; write whose):
- Result: authorised / unclear (ask) / refused (stop)

## 4. Operating mode

Pick one. See [../references/tool-capabilities.md](../references/tool-capabilities.md).

- [ ] Evidence-only (no live inspection performed)
- [ ] Tool-assisted
- [ ] Autonomous (bounded)

## 5. Capability check

| Capability | Result (`available`, `not available`, `not checked`) | How checked |
| --- | --- | --- |
| Read files | | |
| Search repository | | |
| Read-only commands (list the approved ones) | | |
| Specialised artifact analysis | | |
| Network access | | |
| Isolation provided by the host | | |

## 6. Method chosen and why

- Method:
- Missing input or capability that blocks anything (name it exactly):

## 7. Limits

- Files or folders in scope:
- Commands approved (exact text), or `none`:
- Stop conditions: see [../references/safety-boundaries.md](../references/safety-boundaries.md), plus:
- Step limit for autonomous mode:

## 8. Handover

Next skill: `feature-investigator` (if the method is chosen) or `blocked` (say what is needed).
