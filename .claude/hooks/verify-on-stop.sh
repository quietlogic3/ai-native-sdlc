#!/usr/bin/env bash
# Stop hook: when code has uncommitted changes, don't let Claude finish while quick checks fail.
cd "${CLAUDE_PROJECT_DIR:?}" || exit 0
[ -d node_modules ] || exit 0
[ -n "$(git status --porcelain -- src tests e2e index.html '*.ts' '*.js' package.json)" ] || exit 0
if ! out=$(npm run --silent verify:quick 2>&1); then
  printf 'verify:quick failed. Fix it before finishing:\n%s\n' "$out" | tail -40 >&2
  exit 2
fi
