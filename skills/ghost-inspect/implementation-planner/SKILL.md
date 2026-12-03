---
name: implementation-planner
description: "Turn a supported feature report into an original implementation brief with required behaviour, optional choices, acceptance criteria, dependencies, unknowns and ordered tasks. When to use it: after a feature report exists and the person wants to build their own version of the behaviour."
metadata:
  library: ghost-inspect
---
# Skill: Implementation Planner

## Purpose

Write a plan for building the person's own feature from behaviour the evidence
supports. The plan is original work. It is not tested software.

## When to use it

- A feature report from `../evidence-reporter/SKILL.md` exists.
- The person names their own project and wants the behaviour built in it.

## When not to use it

- There is no report: investigate first.
- The person wants a copy of the target's code, text or assets. Do not do that. Say
  it is a licence decision for the person and stop on that point.
- Something has been built and needs checking: `../verification-reviewer/SKILL.md`.

## Steps

1. Read the feature report and its unknowns. Use only what it supports.
2. Copy [../templates/implementation-handoff.md](../templates/implementation-handoff.md).
3. Write the goal in our own words for our own users. Do not paste target code,
   prompts, strings or assets.
4. Split **required behaviour** (cite the evidence IDs) from **optional design
   choices** (the evidence does not force them; give one recommendation and why).
5. Write acceptance criteria that can be checked yes or no, each with how it will be
   checked.
6. List dependencies. Do not decide their licences; flag them for the person.
7. Carry over every unknown and add new risks. If an unknown blocks a requirement,
   say so and say what would settle it.
8. Order the tasks: the smallest slice that can be opened and run first.
9. Fill in the originality note. If reuse of anything is proposed, stop and report it
   to the person.
10. Mark the file "plan only, not implemented, not tested".

## Output

An implementation handoff. Next skill: `../verification-reviewer/SKILL.md`, once
something has been built.
