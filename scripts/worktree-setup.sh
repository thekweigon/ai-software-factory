#!/usr/bin/env bash
# Sets up an agent worktree: links installed dependencies (node_modules, .venv)
# from the main checkout instead of installing them again. In the main checkout itself, the script does nothing.
# The links are excluded in .gitignore and are never committed.
set -euo pipefail
cd "$(dirname "$0")/.." || exit 1
here=$(pwd -P)
main=$(git worktree list --porcelain | sed -n '1s/^worktree //p')
main=$(cd "$main" && pwd -P)
if [ "$here" = "$main" ]; then
  echo "worktree-setup: main checkout, nothing to do."
  exit 0
fi
linked=0
while IFS= read -r dep; do
  rel=${dep#"$main"/}
  target="$here/$rel"
  if [ -e "$target" ] || [ -L "$target" ]; then continue; fi
  mkdir -p "$(dirname "$target")"
  ln -s "$dep" "$target"
  echo "worktree-setup: $rel → main checkout"
  linked=$((linked + 1))
done < <(find "$main" -maxdepth 3 \( -name node_modules -o -name .venv \) -prune -type d -not -path "*/.claude/worktrees/*" 2>/dev/null)
echo "worktree-setup: $linked link(s) created."
