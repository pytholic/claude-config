#!/usr/bin/env bash
# SessionStart hook: add the project's open HAC tasks to the session context.

tasks="${CLAUDE_PROJECT_DIR:-$PWD}/.hac/tasks.md"
[[ -f $tasks ]] || exit 0

echo "Open HAC tasks (.hac/tasks.md):"
cat "$tasks"
