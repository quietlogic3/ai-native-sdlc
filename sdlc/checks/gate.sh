#!/usr/bin/env bash
# Usage: gate.sh "<shell command>". Exit 2 if an agent may not run it. A guardrail, not a sandbox.
cmd=${1-}
[ -n "$cmd" ] || { echo 'gate: no command given' >&2; exit 2; }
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
  [ "$(git branch --show-current 2>/dev/null)" = main ] && deny 'pushing while on main'
fi
exit 0
