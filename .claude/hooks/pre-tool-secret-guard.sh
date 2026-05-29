#!/usr/bin/env bash
# Guard: block hardcoded secrets before Write/Edit/MultiEdit reaches disk.
# Exit 0 = allow, exit 1 = warn, exit 2 = block.

set -euo pipefail

INPUT="$(cat)"

# Extract content fields from JSON (tool_input.content or tool_input.new_string)
CONTENT=$(echo "$INPUT" | python3 -c "
import json, sys
data = json.load(sys.stdin)
ti = data.get('tool_input', {})
parts = [
    ti.get('content', ''),
    ti.get('new_string', ''),
]
print('\n'.join(str(p) for p in parts))
" 2>/dev/null || true)

if [ -z "$CONTENT" ]; then
  exit 0
fi

BLOCKED=0
REASONS=()

# --- Secret patterns (real values, not placeholders) ---
# AWS access keys
if echo "$CONTENT" | grep -qP 'AKIA[0-9A-Z]{16}'; then
  BLOCKED=1; REASONS+=("AWS Access Key ID detected (AKIA...)")
fi

# Generic API key assignments with non-placeholder values
if echo "$CONTENT" | grep -qP '(api_key|API_KEY|apikey|APIKEY)\s*[=:]\s*["\x27][A-Za-z0-9_\-]{20,}["\x27]'; then
  BLOCKED=1; REASONS+=("Potential hardcoded API key assignment")
fi

# OpenAI / Anthropic style keys
if echo "$CONTENT" | grep -qP '(sk-[A-Za-z0-9]{32,}|sk-ant-[A-Za-z0-9\-]{40,})'; then
  BLOCKED=1; REASONS+=("OpenAI or Anthropic secret key detected")
fi

# GitHub tokens
if echo "$CONTENT" | grep -qP 'gh[pousr]_[A-Za-z0-9]{36,}'; then
  BLOCKED=1; REASONS+=("GitHub token detected (ghp_/gho_/ghu_/ghs_/ghr_)")
fi

# Private keys (PEM blocks)
if echo "$CONTENT" | grep -qP '-----BEGIN (RSA |EC |DSA |OPENSSH )?PRIVATE KEY-----'; then
  BLOCKED=1; REASONS+=("PEM private key block detected")
fi

# Hardcoded password assignments
if echo "$CONTENT" | grep -qP '(password|passwd|PASSWD|PASSWORD)\s*[=:]\s*["\x27][^"\x27\$\{<>]{6,}["\x27]'; then
  # Allow obvious placeholders
  if ! echo "$CONTENT" | grep -qP '(password|passwd)\s*[=:]\s*["\x27](your[-_]?password|<password>|\$\{.*\}|REPLACE_ME|xxx|changeme)["\x27]'; then
    BLOCKED=1; REASONS+=("Potential hardcoded password assignment")
  fi
fi

if [ "$BLOCKED" -eq 1 ]; then
  echo "🚫 [secret-guard] Blocked — hardcoded secret detected:"
  for r in "${REASONS[@]}"; do
    echo "   • $r"
  done
  echo ""
  echo "   Fix: use environment variables or a secret manager."
  echo "   Example: api_key = os.environ['API_KEY']"
  exit 2
fi

exit 0
