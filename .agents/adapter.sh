#!/usr/bin/env bash
# Antigravity adapter. Usage: adapter.sh gate|test-lock|format|verify (hook JSON on stdin)
#                             adapter.sh headless "<prompt>"
# Antigravity ignores a failing hook and runs the tool anyway, so blocking is a JSON reply, not an
# exit code, and anything unexpected must reply "deny".
root=$(cd "$(dirname "$0")/.." && pwd) || exit 1
checks=$root/sdlc/checks
cd "$root" || exit 1

if [ "${1-}" = headless ]; then
  exec agy -p "$2" --mode accept-edits
fi

input=$(cat)
field() { printf '%s' "$input" | jq -er "$1" 2>/dev/null; }
reply() { jq -cn --arg d "$1" --arg r "$2" '{decision: $d, reason: $r}'; }
# Run a check and turn its exit code into a reply.
decide() {
  local reason
  if reason=$("$@" 2>&1); then echo '{}'; else reply deny "${reason:-check failed}"; fi
}

case "${1-}" in
  gate)
    if cmd=$(field .toolCall.args.CommandLine); then
      decide "$checks/gate.sh" "$cmd"
    else
      reply deny 'adapter: cannot read hook input'
    fi
    ;;
  test-lock)
    if file=$(field .toolCall.args.Path); then
      decide "$checks/test-lock.sh" "$file"
    else
      reply deny 'adapter: cannot read hook input'
    fi
    ;;
  format)
    "$checks/format.sh" "$(field .toolCall.args.Path)"
    echo '{}'
    ;;
  verify)
    if [ "$(field .continuationActive)" != true ] && ! reason=$("$checks/verify.sh" 2>&1); then
      reply continue "$reason"
    else
      reply stop ''
    fi
    ;;
  *) reply deny 'adapter: unknown check' ;;
esac
