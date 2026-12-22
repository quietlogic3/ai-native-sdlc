#!/usr/bin/env bash
# Usage: test-lock.sh <file>. Exit 2 if the file is a committed test and its repo is on a fix/* branch.
file=${1:?usage: test-lock.sh <file>}
dir=$(dirname "$file")
[ -d "$dir" ] || exit 0
dir=$(cd "$dir" && pwd -P)
root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || exit 0
case "$(git -C "$root" branch --show-current)" in fix/*) ;; *) exit 0 ;; esac
case "$dir/" in "$root"/tests/* | "$root"/e2e/*) ;; *) exit 0 ;; esac
if git -C "$dir" ls-files --error-unmatch "$(basename "$file")" >/dev/null 2>&1; then
  echo "Blocked: $file is a committed test and this is a fix/* branch. Change the code, not the test." >&2
  exit 2
fi
