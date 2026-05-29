#!/usr/bin/env bash
# Guard: block dangerous shell commands before Bash executes them.
# Exit 0 = allow, exit 1 = warn, exit 2 = block.

set -euo pipefail

INPUT="$(cat)"

CMD=$(echo "$INPUT" | python3 -c "
import json, sys
data = json.load(sys.stdin)
ti = data.get('tool_input', {})
print(ti.get('command', ''))
" 2>/dev/null || true)

if [ -z "$CMD" ]; then
  exit 0
fi

BLOCKED=0
WARNED=0
REASONS=()

# --- Hard block: destructive deletions ---
if echo "$CMD" | grep -qP 'rm\s+-[a-zA-Z]*r[a-zA-Z]*f\s+(\/|~|\$HOME|\$\{HOME\})\b'; then
  BLOCKED=1; REASONS+=("Recursive force-delete of root/home directory")
fi

if echo "$CMD" | grep -qP 'rm\s+-[a-zA-Z]*f[a-zA-Z]*\s+(\/etc|\/usr|\/bin|\/sbin|\/boot|\/sys|\/proc)\b'; then
  BLOCKED=1; REASONS+=("Force-delete of critical system directory")
fi

# --- Hard block: pipe-to-shell ---
if echo "$CMD" | grep -qP '(curl|wget)\s+.*\|\s*(bash|sh|zsh|ksh|dash)'; then
  BLOCKED=1; REASONS+=("curl/wget piped directly to shell (pipe-to-shell attack vector)")
fi

# --- Hard block: writing to system-critical files ---
if echo "$CMD" | grep -qP '(>|tee)\s*(\/etc\/(passwd|shadow|sudoers|hosts)|\/root\/)'; then
  BLOCKED=1; REASONS+=("Writing to privileged system file")
fi

# --- Warn: chmod 777 on sensitive paths ---
if echo "$CMD" | grep -qP 'chmod\s+(777|a\+rwx)\s+(\/|~|\$HOME|\/etc)'; then
  WARNED=1; REASONS+=("chmod 777 on root/home/etc (security risk)")
fi

# --- Warn: nohup detached processes ---
if echo "$CMD" | grep -qP 'nohup\s+.*&\s*$'; then
  WARNED=1; REASONS+=("Detached background process via nohup — verify intent")
fi

if [ "$BLOCKED" -eq 1 ]; then
  echo "🚫 [dangerous-cmd] Blocked — high-risk command detected:"
  for r in "${REASONS[@]}"; do
    echo "   • $r"
  done
  echo ""
  echo "   Command: $CMD"
  exit 2
fi

if [ "$WARNED" -eq 1 ]; then
  echo "⚠️  [dangerous-cmd] Warning — potentially risky command:"
  for r in "${REASONS[@]}"; do
    echo "   • $r"
  done
  echo ""
  echo "   Command: $CMD"
  echo "   Proceeding, but review carefully."
  exit 1
fi

exit 0
