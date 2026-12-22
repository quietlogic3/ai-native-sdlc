# Lessons

One entry per repeated mistake or incident: date, what happened, what now prevents it.

## 2026-12-22: the production gate blocks commands that only mention a gated action
The hook matches text anywhere in a command, so a PR description quoting a gated command was blocked.
For now, pass such text from a file (`--body-file`). The hook errs on the side of blocking.
