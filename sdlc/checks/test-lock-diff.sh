#!/usr/bin/env bash
# Usage: test-lock-diff.sh <git diff range or --cached>. Exit 2 if existing tests were changed or deleted.
changed=$(git diff --no-renames --name-only --diff-filter=MD "$@" -- tests e2e) || exit 2
if [ -n "$changed" ]; then
  printf 'Blocked: a fix/* branch must not change or delete existing tests:\n%s\n' "$changed" >&2
  exit 2
fi
