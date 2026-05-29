#!/usr/bin/env bash
# Post-write syntax check: verify Python files compile and JSON is valid.
# Exit 1 to surface errors; does not block the tool result.

set -uo pipefail

INPUT="$(cat)"

FILE=$(echo "$INPUT" | python3 -c "
import json, sys
data = json.load(sys.stdin)
ti = data.get('tool_input', {})
print(ti.get('file_path', ''))
" 2>/dev/null || true)

if [ -z "$FILE" ] || ! [ -f "$FILE" ]; then
  exit 0
fi

case "$FILE" in
  *.py)
    if ! python3 -m py_compile "$FILE" 2>/tmp/syntax-check-err; then
      echo "⚠️  [syntax-check] Python syntax error in $FILE:"
      cat /tmp/syntax-check-err
      exit 1
    fi
    echo "✅ [syntax-check] Python OK: $FILE"
    ;;
  *.json)
    if ! python3 -c "import json,sys; json.load(open('$FILE'))" 2>/tmp/syntax-check-err; then
      echo "⚠️  [syntax-check] JSON parse error in $FILE:"
      cat /tmp/syntax-check-err
      exit 1
    fi
    echo "✅ [syntax-check] JSON OK: $FILE"
    ;;
  *.sh)
    if command -v bash &>/dev/null; then
      if ! bash -n "$FILE" 2>/tmp/syntax-check-err; then
        echo "⚠️  [syntax-check] Bash syntax error in $FILE:"
        cat /tmp/syntax-check-err
        exit 1
      fi
      echo "✅ [syntax-check] Bash OK: $FILE"
    fi
    ;;
esac

exit 0
