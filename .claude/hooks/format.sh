#!/usr/bin/env bash
# PostToolUse hook: format the file Claude just edited.
file=$(jq -r '.tool_input.file_path // empty')
cd "${CLAUDE_PROJECT_DIR:?}" || exit 0
[ -f "$file" ] && npx --no-install prettier --write --ignore-unknown "$file" >/dev/null 2>&1
exit 0
