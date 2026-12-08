#!/usr/bin/env python3
"""PreToolUse hook: block access to .env files; allow .env.sample and .env.example."""

import json
import re
import sys

ENV_FILE = re.compile(r"(?<![\w.])\.env(?:\.[\w-]+)*(?![\w.-])")
ALLOWED = {".env.sample", ".env.example"}
CHECKED_KEYS = ("file_path", "path", "glob", "command")


def main() -> int:
    """Exit 2 with a reason when the tool call names a .env file."""
    tool_input = json.load(sys.stdin).get("tool_input", {})
    text = " ".join(str(tool_input.get(key, "")) for key in CHECKED_KEYS)
    blocked = sorted({name for name in ENV_FILE.findall(text) if name not in ALLOWED})
    if not blocked:
        return 0
    print(
        f"Blocked: {', '.join(blocked)} can hold secrets. "
        "Use .env.sample or .env.example, or ask the user for the value.",
        file=sys.stderr,
    )
    return 2


if __name__ == "__main__":
    sys.exit(main())
