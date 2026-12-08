#!/usr/bin/env bash
# PostToolUse hook: lint-fix and format the Python file Claude just edited.
# F401 (unused import) is not auto-fixed, so an import added before its first use survives.

file=$(jq -r '.tool_input.file_path // empty')
[[ $file == *.py && -f $file ]] || exit 0

ruff="${CLAUDE_PROJECT_DIR:-$PWD}/.venv/bin/ruff"
[[ -x $ruff ]] || ruff=$(command -v ruff) || exit 0

"$ruff" check --fix --unfixable F401 --force-exclude --quiet "$file" >/dev/null 2>&1
"$ruff" format --force-exclude --quiet "$file" >/dev/null 2>&1
exit 0
