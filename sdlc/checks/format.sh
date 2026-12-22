#!/usr/bin/env bash
# Usage: format.sh <file>. Best effort; never blocks.
file=${1:-}
[ -f "$file" ] || exit 0
file=$(cd "$(dirname "$file")" && pwd)/$(basename "$file")
cd "$(dirname "$0")/../.." && npx --no-install prettier --write --ignore-unknown "$file" >/dev/null 2>&1
exit 0
