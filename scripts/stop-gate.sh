#!/usr/bin/env bash
# Stop hook: if there are uncommitted code changes (outside docs/), check.sh must be green
# before the session reports “done”. Exit 2 = Claude keeps working and sees the error message.
input=$(cat)
echo "$input" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0   # no endless loop
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0
changed=$(git status --porcelain | awk '{print $NF}' | grep -vE '^(docs/|CHANGELOG\.md|README\.md)' || true)
[ -z "$changed" ] && exit 0
if ! out=$(scripts/check.sh 2>&1); then
  echo "Quality gate not passed – please fix before you finish:" >&2
  echo "$out" | tail -40 >&2
  exit 2
fi
exit 0
