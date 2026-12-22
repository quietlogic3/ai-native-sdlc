#!/usr/bin/env bash
# PreToolUse hook: on fix/* branches, committed tests are the proof of the bug and can't be edited.
file=$(jq -er '.tool_input.file_path') || { echo 'protect-tests: cannot read hook input' >&2; exit 2; }
dir=$(dirname "$file")
[ -d "$dir" ] || exit 0
root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || exit 0
case "$(git -C "$root" branch --show-current)" in fix/*) ;; *) exit 0 ;; esac
case "${file#"$root"/}" in tests/* | e2e/*) ;; *) exit 0 ;; esac
if git -C "$dir" ls-files --error-unmatch "$(basename "$file")" >/dev/null 2>&1; then
  echo "Blocked: $file is a committed test and this is a fix/* branch. Change the code, not the test." >&2
  exit 2
fi
