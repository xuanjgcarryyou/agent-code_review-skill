#!/usr/bin/env bash
# Post-write formatter: run ruff/black on modified Python files.
# Does not block — formatter absence or failure is non-fatal.

set -uo pipefail

INPUT="$(cat)"

# Extract the file path that was written/edited
FILE=$(echo "$INPUT" | python3 -c "
import json, sys
data = json.load(sys.stdin)
ti = data.get('tool_input', {})
print(ti.get('file_path', ''))
" 2>/dev/null || true)

if [ -z "$FILE" ]; then
  exit 0
fi

# Only process Python files
if [[ "$FILE" != *.py ]]; then
  exit 0
fi

if ! [ -f "$FILE" ]; then
  exit 0
fi

# Try ruff first (faster), fall back to black
if command -v ruff &>/dev/null; then
  ruff format "$FILE" --quiet 2>/dev/null && echo "✅ [post-format] ruff formatted: $FILE" || true
elif command -v black &>/dev/null; then
  black "$FILE" --quiet 2>/dev/null && echo "✅ [post-format] black formatted: $FILE" || true
fi

exit 0
