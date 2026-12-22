#!/usr/bin/env bash
# PreToolUse hook: Claude may prepare a release but not pass the gate. A guardrail, not a sandbox.
cmd=$(jq -er '.tool_input.command') || { echo 'production-gate: cannot read hook input' >&2; exit 2; }
deny() {
  echo "Blocked by production gate: $1. The owner does this step." >&2
  exit 2
}
has() { printf '%s' "$cmd" | grep -Eq -- "$1"; }

has 'pending_deployments' && deny 'approving a deployment'
has 'gh +workflow +run +[^;&|]*deploy' && deny 'dispatching a deploy'
has 'gh +pr +merge|gh +api +[^;&|]*/(merge|merges)([^a-z_]|$)' && deny 'merging'
if has 'git( +-C +[^ ]+)? +push'; then
  has 'git[^;&|]* push[^;&|]*[ :/+]main([^A-Za-z0-9_./-]|$)' && deny 'pushing to main'
  [ "$(git -C "${CLAUDE_PROJECT_DIR:-.}" branch --show-current)" = main ] && deny 'pushing while on main'
fi
exit 0
