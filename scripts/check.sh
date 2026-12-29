#!/usr/bin/env bash
# Quality gate: runs all checks in scripts/check.d/ in name order.
#   scripts/check.sh            all stages
#   scripts/check.sh 10 30      only stages whose file name starts with one of the patterns (e.g. 10-lint.sh)
#   scripts/check.sh --list     list stages
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
shopt -s nullglob
checks=(scripts/check.d/*.sh)
if [ ${#checks[@]} -eq 0 ]; then
  echo "check.sh: no checks configured (the architect creates them in scripts/check.d/)."
  exit 0
fi
if [ "${1:-}" = "--list" ]; then
  for c in "${checks[@]}"; do basename "$c"; done
  exit 0
fi
selected=()
for c in "${checks[@]}"; do
  name=$(basename "$c")
  if [ $# -eq 0 ]; then selected+=("$c"); continue; fi
  for pattern in "$@"; do
    case "$name" in "$pattern"*) selected+=("$c"); break ;; esac
  done
done
if [ ${#selected[@]} -eq 0 ]; then
  echo "check.sh: no stage matches: $*" >&2
  exit 2
fi
failed=()
for c in "${selected[@]}"; do
  echo "▶ $(basename "$c")"
  start=$SECONDS
  if bash "$c"; then echo "  ✅ ok ($((SECONDS - start)) s)"; else echo "  ❌ failed ($((SECONDS - start)) s)"; failed+=("$(basename "$c")"); fi
done
if [ ${#failed[@]} -gt 0 ]; then
  echo "Quality gate NOT passed: ${failed[*]}" >&2
  exit 1
fi
if [ $# -eq 0 ]; then echo "Quality gate passed."; else echo "Selected stages passed (not a full run)."; fi
