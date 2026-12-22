# Plan stage: write intent.md

Input: an idea or an issue number from the owner.

1. If given an issue number, read it with `gh issue view`.
2. Interview the owner until the problem, the users, what success looks like and what is out of scope are clear. Ask only what you can't work out yourself.
3. Pick the next number in `docs/changes/` and write `docs/changes/NNN-name/intent.md` from `docs/templates/intent.md`.
4. Describe the problem and outcome, not the solution.
5. Stop and ask the owner to approve. After approval, set `Status: approved` and commit on the change's branch.
