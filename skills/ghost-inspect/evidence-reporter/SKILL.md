---
name: evidence-reporter
description: "Turn investigation evidence records into one feature report with stable IDs, separated observations and inferences, contradictions, unknowns and redactions. When to use it: after evidence has been collected and a person or another model needs a clear, checkable answer."
metadata:
  library: ghost-inspect
---
# Skill: Evidence Reporter

## Purpose

Make the findings readable and checkable. Every important claim points to an evidence
ID. Nothing sensitive leaves in the report. An inference is never written as a fact.

## When to use it

- Evidence records exist from `../feature-investigator/SKILL.md`, or the person
  supplied excerpts or tool output to be written up.
- Someone must read or reuse the findings, including another model.

## When not to use it

- No evidence yet: start at `../target-router/SKILL.md`.
- The goal is a build plan: use `../implementation-planner/SKILL.md` on a finished report.

## Steps

1. Read [../references/evidence-format.md](../references/evidence-format.md) and
   [../references/safety-boundaries.md](../references/safety-boundaries.md).
2. Give every record a stable ID (EV-001, EV-002...). Never renumber after a report
   has been shared; mark a wrong record `withdrawn` and add a new one.
3. Check each record: it has a locator, an acquisition method, an observation and a
   separate interpretation. Write `unknown` for anything missing. Never fill in a
   timestamp, hash, line number or tool output you do not have.
4. **Redact before writing anything model-visible or shareable:** credentials, tokens,
   personal data and proprietary text beyond a short quote. Replace with
   `[REDACTED: kind]` and note it in the record. Sending text to an external model or
   service is a data transfer, so do not do it by default.
5. Copy [../templates/feature-report.md](../templates/feature-report.md) and fill it in:
   short answer, evidence list, observations, inferences, unknowns, contradictions,
   failure behaviour, redactions and limits.
6. Every sentence in observations and inferences cites IDs. A sentence with no
   evidence is listed under unknowns or marked unsupported.
7. Record contradictions and missing context; do not pick a winner silently.
8. State the operating mode and whether any live inspection was done.
9. Run the review checklist at the end of the template before handing over.

## Output

One feature report. Hand it to `../implementation-planner/SKILL.md` if the person
wants to build something.
