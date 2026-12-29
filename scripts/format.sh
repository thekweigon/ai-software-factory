#!/usr/bin/env bash
# Hook after Write/Edit: formats the changed file if the project has a matching formatter.
# Never fails (formatting must not block the work).
f=$(sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)
[ -n "$f" ] && [ -f "$f" ] || exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
case "$f" in
  *.py) [ -f pyproject.toml ] && command -v uv >/dev/null && uv run --quiet ruff format "$f" >/dev/null 2>&1 ;;
  *.ts|*.tsx|*.js|*.jsx|*.css|*.json|*.html) [ -x node_modules/.bin/prettier ] && node_modules/.bin/prettier --write "$f" >/dev/null 2>&1 ;;
esac
exit 0
