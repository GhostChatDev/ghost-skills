# Verification report

Written by `verification-reviewer`. A status here comes only from a command or check
that actually ran and whose output you saw. A manual read is recorded as
`manual review`, never as a test.

- Title:
- Build or change under review:
- Handoff reviewed: (from the implementation handoff)
- Environment: OS, runtime and version, tool versions (`unknown` if not known)

## 1. Requirements against checks

Status is one of: `passed`, `failed`, `not run`, `blocked`.

| Requirement or criterion | Check | Kind (automated / manual review) | Status | Result or reason |
| --- | --- | --- | --- | --- |
| R1 / A1 | | | | |

## 2. Commands run

| Command | Environment | Exit code | Output summary (redacted) |
| --- | --- | --- | --- |
| | | | |

## 3. Not run or blocked

What could not be run, and what is missing (a runtime, access, a file).

## 4. Failures

Each failure: what failed, the first error line, the suspected cause (labelled as a
suspicion), the fix to try.

## 5. What this does not show

- Passing checks cover only what they test. They do not prove the new feature
  behaves like the one that was studied.
- Anything not listed in section 1 was not verified.

## 6. Check integrity

- [ ] No test, check or workflow step was removed, skipped or weakened to get a pass.
- [ ] No expected value was changed to fit the output without a stated reason.

## 7. Verdict

One of: `meets the criteria that were run` / `failing` / `incomplete (list not run)`.
No word like "equivalent" or "works" without the check that proves it.
