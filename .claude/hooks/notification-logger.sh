#!/usr/bin/env bash
# Audit logger: write every Claude Code notification to .claude/audit.log
# with log rotation (keeps last 5000 lines).

set -uo pipefail

LOG_FILE=".claude/audit.log"
MAX_LINES=5000
ROTATE_AT=6000

INPUT="$(cat)"

# Extract notification summary
SUMMARY=$(echo "$INPUT" | python3 -c "
import json, sys
try:
    data = json.load(sys.stdin)
    event   = data.get('hook_event_name', data.get('event', 'notification'))
    tool    = data.get('tool_name', '')
    message = data.get('message', '')
    parts = [p for p in [event, tool, message] if p]
    print(' | '.join(parts))
except Exception:
    print('(unparseable notification)')
" 2>/dev/null || echo "(parse error)")

TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ" 2>/dev/null || date +"%Y-%m-%dT%H:%M:%SZ")"

# Ensure log directory exists
mkdir -p "$(dirname "$LOG_FILE")"

# Append log entry
echo "$TIMESTAMP  $SUMMARY" >> "$LOG_FILE"

# Rotate if over threshold
if [ -f "$LOG_FILE" ]; then
  LINE_COUNT=$(wc -l < "$LOG_FILE" | tr -d ' ')
  if [ "${LINE_COUNT:-0}" -gt "$ROTATE_AT" ]; then
    TMPFILE="$LOG_FILE.tmp"
    tail -n "$MAX_LINES" "$LOG_FILE" > "$TMPFILE" && mv "$TMPFILE" "$LOG_FILE"
  fi
fi

exit 0
