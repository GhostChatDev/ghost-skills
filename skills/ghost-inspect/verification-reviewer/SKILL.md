---
name: verification-reviewer
description: "Compare declared requirements with the checks that actually ran, and report each as passed, failed, not run or blocked. When to use it: after something was built from an implementation handoff, or when the person asks whether a claim of working is backed by real checks."
metadata:
  library: ghost-inspect
---
# Skill: Verification Reviewer

## Purpose

Say plainly what was proven. A status comes only from a command or check that ran
and whose output was seen. Passing a few tests does not prove the new feature
behaves like the one that was studied.

## When to use it

- An implementation exists and has an implementation handoff with acceptance criteria.
- The person asks "does it work?" and the answer must come from real checks.

## When not to use it

- Nothing has been built yet: `../implementation-planner/SKILL.md`.
- You are asked to make a failing check pass by removing or loosening it. Do not;
  fix the cause or report it.

## Steps

1. Read the handoff. List each requirement and acceptance criterion.
2. Find the repository's own checks (test scripts, CI files, a checklist). Run the ones
   that are safe and available. If a run needs a runtime, service or access you do not
   have, record it as `blocked` and name what is missing.
3. Copy [../templates/verification-report.md](../templates/verification-report.md).
4. For each criterion record the check, its kind (automated or manual review), the
   status (`passed`, `failed`, `not run`, `blocked`) and the result. A manual read is
   written as "manual review". It is never counted as an executed test.
5. Record every command run: exact text, environment, exit code, redacted output summary.
6. For each failure give the first error line, a suspected cause labelled as a
   suspicion, and the fix to try.
7. Check integrity: confirm no test, check or workflow step was removed, skipped or
   weakened, and no expected value was changed just to fit the output.
8. Write what the checks do not show. Do not write "equivalent", "identical" or
   "works" without the check that proves it.
9. Give the verdict: `meets the criteria that were run`, `failing` or `incomplete`.

## Output

A verification report. If anything is `not run` or `blocked`, the verdict cannot be a
plain pass.
