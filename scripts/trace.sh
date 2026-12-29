#!/usr/bin/env bash
# Traceability: does every acceptance criterion (US-xxx/AC-n) have at least one test?
# Exit 1 if a story with the status "done" or "released" has untested criteria,
# if no criteria (**AC-1:** …) are recognized in it, or if a story has an unknown status.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
shopt -s nullglob
test_files=()
while IFS= read -r f; do test_files+=("$f"); done < <(git ls-files 2>/dev/null | grep -Ei '(^|/)(tests?|e2e|__tests__)/|\.(test|spec)\.|_test\.|test_')
problems=()
printf "%-8s %-12s %-6s %s\n" STORY STATUS ACs "WITHOUT TEST"
for f in docs/stories/US-*.md; do
  id=$(basename "$f" .md | grep -oE '^US-[0-9]+')
  status=$(grep -m1 -E '^status:' "$f" | awk '{print $2}')
  acs=$(grep -oE '\*\*AC-[0-9]+' "$f" | tr -d '*' | sort -u -t- -k2n)
  missing=()
  for ac in $acs; do
    if [ ${#test_files[@]} -eq 0 ] || ! grep -qE "$id/$ac([^0-9]|\$)" "${test_files[@]}" 2>/dev/null; then missing+=("$ac"); fi
  done
  n=$(echo "$acs" | grep -c . || true)
  printf "%-8s %-12s %-6s %s\n" "$id" "$status" "$n" "${missing[*]:--}"
  case "$status" in
    draft|checked|planned|in-progress|in-review) ;;
    done|released)
      if [ "$n" -eq 0 ]; then problems+=("$id: no acceptance criteria recognized (expected **AC-1:** …)")
      elif [ ${#missing[@]} -gt 0 ]; then problems+=("$id: untested acceptance criteria: ${missing[*]}"); fi ;;
    *) problems+=("$id: unknown status '$status' (see CLAUDE.md, Story status)") ;;
  esac
done
if [ ${#problems[@]} -gt 0 ]; then printf 'Error: %s\n' "${problems[@]}" >&2; exit 1; fi
