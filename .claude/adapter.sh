#!/usr/bin/env bash
# Claude Code adapter. Usage: adapter.sh gate|test-lock|format|verify (hook JSON on stdin)
#                             adapter.sh headless "<prompt>"
root=$(cd "$(dirname "$0")/.." && pwd) || exit 2
checks=$root/sdlc/checks
cd "$root" || exit 2

if [ "${1-}" = headless ]; then
  exec claude -p "$2" --permission-mode dontAsk --allowedTools 'Read,Edit,Write,Bash(npm run *)' --max-turns 30
fi

input=$(cat)
field() { printf '%s' "$input" | jq -er "$1" 2>/dev/null; }
unreadable() {
  echo 'adapter: cannot read hook input' >&2
  exit 2
}

case "${1-}" in
  gate)
    cmd=$(field .tool_input.command) || unreadable
    exec "$checks/gate.sh" "$cmd"
    ;;
  test-lock)
    file=$(field .tool_input.file_path) || unreadable
    exec "$checks/test-lock.sh" "$file"
    ;;
  format) exec "$checks/format.sh" "$(field .tool_input.file_path)" ;;
  verify) exec "$checks/verify.sh" ;;
  *) unreadable ;;
esac
