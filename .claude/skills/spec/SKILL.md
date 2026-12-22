---
name: spec
description: "Design stage: turn an approved intent.md into spec.md."
argument-hint: "[change folder]"
disable-model-invocation: true
---
Write the spec for: $ARGUMENTS

1. Read that folder's `intent.md`. If it isn't `Status: approved`, stop and say so.
2. Load the `design-constraints` skill.
3. Write `spec.md` from `docs/templates/spec.md`. Every requirement gets an ID and must be testable.
4. List conflicts and open questions under "Concerns".
5. Stop and ask the owner to approve. After approval, set `Status: approved` and commit.
