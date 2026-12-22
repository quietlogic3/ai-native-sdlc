---
name: intent
description: "Plan stage: interview the owner and write intent.md for a new change."
argument-hint: "[idea or issue number]"
disable-model-invocation: true
---
Capture the intent for: $ARGUMENTS

1. If given an issue number, read it with `gh issue view`.
2. Interview the owner with AskUserQuestion until the problem, the users, what success looks like and what is out of scope are clear. Ask only what you can't work out yourself.
3. Pick the next number in `docs/changes/` and write `docs/changes/NNN-name/intent.md` from `docs/templates/intent.md`.
4. Describe the problem and outcome, not the solution.
5. Stop and ask the owner to approve. After approval, set `Status: approved` and commit on the change's branch.
