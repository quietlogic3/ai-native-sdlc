#!/usr/bin/env bash
# Codex adapter. Usage: adapter.sh gate|test-lock|format|verify (hook JSON on stdin)
#                       adapter.sh headless "<prompt>"
root=$(cd "$(dirname "$0")/.." && pwd) || exit 2
checks=$root/sdlc/checks
cd "$root" || exit 2

if [ "${1-}" = headless ]; then
  exec codex exec --sandbox workspace-write "$2"
fi

input=$(cat)
field() { printf '%s' "$input" | jq -er "$1" 2>/dev/null; }
unreadable() {
  echo 'adapter: cannot read hook input' >&2
  exit 2
}
# File edits arrive as one apply_patch text that can touch several files.
patched_files() {
  local patch base
  patch=$(field .tool_input.command) || return 1
  base=$(field .cwd) || base=$root
  printf '%s\n' "$patch" |
    sed -nE 's/^\*\*\* (Add File|Update File|Delete File|Move to): (.*)$/\2/p' |
    while IFS= read -r path; do
      case "$path" in /*) echo "$path" ;; *) echo "$base/$path" ;; esac
    done
}

case "${1-}" in
  gate)
    cmd=$(field .tool_input.command) || unreadable
    exec "$checks/gate.sh" "$cmd"
    ;;
  test-lock)
    files=$(patched_files) && [ -n "$files" ] || unreadable
    while IFS= read -r file; do
      "$checks/test-lock.sh" "$file" || exit 2
    done <<<"$files"
    ;;
  format)
    patched_files | while IFS= read -r file; do "$checks/format.sh" "$file"; done
    ;;
  verify)
    [ "$(field .stop_hook_active)" = true ] && exit 0
    exec "$checks/verify.sh"
    ;;
  *) unreadable ;;
esac
