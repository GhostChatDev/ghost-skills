# SYNTHETIC EXAMPLE: one question through all five skills

**This example is made up.** "Notely" is an invented note-taking app. Its paths, line
numbers, hashes and outputs do not exist and were not produced by any tool. Do not
copy them as facts. It shows the shape of the work only.

Question: "How does Notely's autosave decide when to save?"

## 1. target-router

```
Question:      How does Notely autosave decide when to save?
Target:        Notely (synthetic), version unknown, hash unknown
Authorisation: The person says it is their own project (statement, not verified)
Mode:          evidence-only. The person pasted two excerpts. No live inspection was performed.
Tools:         read files: not available; run commands: not available
Method:        read the supplied excerpts only
Limits:        the two excerpts; no commands
```

## 2. feature-investigator (records, SYNTHETIC)

```
ID: EV-001   SYNTHETIC EXAMPLE
Source locator:  src/autosave.js:10-18 (synthetic excerpt)
Acquisition:     supplied excerpt
OBSERVATION:     A function schedules save() with a timer of 2000 ms after each edit event
                 and clears any earlier timer.
INTERPRETATION:  Saves wait for a 2 s pause in typing (confidence: medium).
Supports: none   Contradicts: none
Limitations:     only this excerpt was seen

ID: EV-002   SYNTHETIC EXAMPLE
Source locator:  src/autosave.js:30-34 (synthetic excerpt)
Acquisition:     supplied excerpt
OBSERVATION:     On a window "blur" event, save() is called at once.
INTERPRETATION:  Leaving the window saves without waiting (confidence: medium).
Supports: none   Contradicts: none
Limitations:     the code that calls save() was not supplied
```

Unknowns: what save() does on a network error; whether a closed tab triggers a save.

## 3. evidence-reporter (short form)

- **Short answer:** Autosave appears to save after a 2-second typing pause, and at
  once when the window loses focus. Confidence: medium. Biggest unknown: failure behaviour.
- **Observations:** a 2000 ms timer is reset on each edit [EV-001]; blur calls save() directly [EV-002].
- **Inferences:** the timer works as a debounce [EV-001, confidence medium].
- **Unknowns:** error handling in save(); tab close.
- **Contradictions:** none.
- **Redactions:** none needed. Live inspection: none.

## 4. implementation-planner (short form)

Status: plan only, not implemented, not tested.

| # | Required behaviour | Evidence |
| --- | --- | --- |
| R1 | Save after a pause in typing | EV-001 |
| R2 | Save when the window loses focus | EV-002 |

Optional choice D1: the length of the pause. The evidence shows 2000 ms in the studied
app; our own value is our decision. Acceptance A1: "typing then waiting saves once".
Acceptance A2: "switching window saves at once". Unknowns carried over: error handling.

## 5. verification-reviewer (short form)

Nothing has been built in this example, so no command was run.

| Criterion | Check | Kind | Status |
| --- | --- | --- | --- |
| A1 | unit test of the pause | not written | not run |
| A2 | unit test of blur | not written | not run |

Verdict: `incomplete (A1, A2 not run)`. A pass here would show only that the two tests
pass. It would not show that our autosave behaves like Notely's in every case.
