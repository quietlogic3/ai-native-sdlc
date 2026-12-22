---
name: plan-doc
description: "Build stage: turn an approved spec.md into plan.md before any code is written."
argument-hint: "[change folder]"
disable-model-invocation: true
---
Write the implementation plan for: $ARGUMENTS

1. Read `intent.md` and `spec.md`. If the spec isn't `Status: approved`, stop and say so.
2. Read the code the change touches. Edit no code.
3. Write `plan.md` from `docs/templates/plan.md`. Map every requirement ID to the test that proves it.
4. Stop and ask the owner to approve. After approval, set `Status: approved` and commit.
