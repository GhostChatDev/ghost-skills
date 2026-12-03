# Ghost Inspect

Five portable skills for investigating software you are allowed to study: pick a
target and one question, collect evidence, report it, plan an original build, and
check what was really proven. Markdown and JSON only.

This is separate from the game skills in `../ghost-game-engine/README.md`. Use one pack or
the other for a task, or both when a game is the thing being studied.

## What this pack is not

- Not an analysis engine, CLI, MCP server, sandbox or evidence database.
- Not able to inspect anything by itself. Markdown cannot open a file. A model can
  only use the inputs and tools its host actually gives it.
- Not a permission system. A host runtime must enforce permissions and isolation;
  these files only tell the model how to behave inside them.
- Not tested across models. No model compatibility test has been run. Portable
  instructions do not guarantee equal results on different models.

## The skills

| Step | Skill | Use it to |
| --- | --- | --- |
| 1 | [target-router](target-router/SKILL.md) | Fix the question, target, authorisation, mode and method. |
| 2 | [feature-investigator](feature-investigator/SKILL.md) | Trace one feature and write evidence records. |
| 3 | [evidence-reporter](evidence-reporter/SKILL.md) | Turn records into a report with observations, inferences and unknowns. |
| 4 | [implementation-planner](implementation-planner/SKILL.md) | Plan your own original build from supported behaviour. |
| 5 | [verification-reviewer](verification-reviewer/SKILL.md) | Report what checks passed, failed, did not run or were blocked. |

Run them in order. Stop after any step that answers the question.

## Operating modes

Choose the lowest mode that can answer the question. Modes are execution paths, not
quality grades. Tool availability is checked, never assumed
([tool-capabilities](references/tool-capabilities.md)).

1. **Evidence-only.** Read supplied artifacts, excerpts or analysis results. The report
   says "No live inspection was performed."
2. **Tool-assisted.** Use available, authorised tools. Record the tool, target, scope
   and result for each call.
3. **Autonomous.** A bounded investigation with suitable tool access, inside the stated
   permissions, with a step limit and stop conditions.

## Shared files

- [references/evidence-format.md](references/evidence-format.md): the evidence record and its rules.
- [references/safety-boundaries.md](references/safety-boundaries.md): untrusted input, privacy, stop conditions.
- [references/tool-capabilities.md](references/tool-capabilities.md): what to check before using a tool, per mode.
- Templates: [investigation-brief](templates/investigation-brief.md),
  [evidence-record](templates/evidence-record.md),
  [feature-report](templates/feature-report.md),
  [implementation-handoff](templates/implementation-handoff.md),
  [verification-report](templates/verification-report.md).
- [examples/synthetic-walkthrough.md](examples/synthetic-walkthrough.md): a made-up
  question followed through all five skills. It is labelled synthetic and describes no real software.
- [manifest.json](manifest.json): machine-readable list of the skills and files.
- Research record: [../../docs/ghost-inspect-research.md](../../docs/ghost-inspect-research.md).

## Using the pack

Selecting this repository in a session is not a global install; an agent sees it only
for that session. To use the pack in another project or model, see
[../../ADD-TO-YOUR-PROJECT.md](../../ADD-TO-YOUR-PROJECT.md) (section "Ghost Inspect"). The
installer script does not copy this pack; copy it by hand.

## Where the design comes from

Skill files follow the Agent Skills layout (`name` and `description` frontmatter, one
folder per skill). The research record lists what was read and what could not be read.
Nothing from upstream projects is copied.
