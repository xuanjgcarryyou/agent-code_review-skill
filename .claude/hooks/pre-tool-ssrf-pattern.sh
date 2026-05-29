#!/usr/bin/env bash
# Guard: detect high-risk SSRF patterns in Bash commands and WebFetch URLs.
# Exit 0 = allow, exit 1 = warn (human review), exit 2 = block (clear risk).

set -euo pipefail

INPUT="$(cat)"

# Extract URL or command content
CONTENT=$(echo "$INPUT" | python3 -c "
import json, sys
data = json.load(sys.stdin)
ti = data.get('tool_input', {})
# For Bash: command field; for WebFetch: url field
parts = [
    ti.get('command', ''),
    ti.get('url', ''),
]
print('\n'.join(str(p) for p in parts))
" 2>/dev/null || true)

if [ -z "$CONTENT" ]; then
  exit 0
fi

BLOCKED=0
WARNED=0
REASONS=()

# --- Hard block: cloud metadata endpoints ---
if echo "$CONTENT" | grep -qP '169\.254\.169\.254'; then
  BLOCKED=1; REASONS+=("AWS instance metadata endpoint (169.254.169.254)")
fi

if echo "$CONTENT" | grep -qiP 'metadata\.google\.internal'; then
  BLOCKED=1; REASONS+=("GCP metadata server (metadata.google.internal)")
fi

if echo "$CONTENT" | grep -qiP '169\.254\.170\.2'; then
  BLOCKED=1; REASONS+=("AWS ECS metadata endpoint (169.254.170.2)")
fi

# --- Hard block: private IP ranges in HTTP requests ---
if echo "$CONTENT" | grep -qP '(https?://)10\.\d+\.\d+\.\d+'; then
  BLOCKED=1; REASONS+=("HTTP request to RFC1918 10.x.x.x range")
fi

if echo "$CONTENT" | grep -qP '(https?://)172\.(1[6-9]|2\d|3[01])\.\d+\.\d+'; then
  BLOCKED=1; REASONS+=("HTTP request to RFC1918 172.16-31.x.x range")
fi

if echo "$CONTENT" | grep -qP '(https?://)192\.168\.\d+\.\d+'; then
  BLOCKED=1; REASONS+=("HTTP request to RFC1918 192.168.x.x range")
fi

# --- Hard block: loopback with suspicious path ---
if echo "$CONTENT" | grep -qP '(https?://)(localhost|127\.0\.0\.1)(:\d+)?/(admin|api|internal|metrics|health|debug|manage)'; then
  BLOCKED=1; REASONS+=("Localhost request to sensitive internal endpoint")
fi

# --- Warn: general localhost/127.0.0.1 ---
if echo "$CONTENT" | grep -qP '(https?://)(localhost|127\.0\.0\.1)'; then
  WARNED=1; REASONS+=("Request to localhost — confirm this is intentional local dev usage")
fi

# --- Warn: URL with user-controlled parameter pattern ---
if echo "$CONTENT" | grep -qP '(curl|wget)\s+.*\$\{?[A-Z_]+\}?\s'; then
  WARNED=1; REASONS+=("Shell variable used in curl/wget URL — verify it cannot be user-controlled")
fi

if [ "$BLOCKED" -eq 1 ]; then
  echo "🚫 [ssrf-pattern] Blocked — SSRF risk detected:"
  for r in "${REASONS[@]}"; do
    echo "   • $r"
  done
  echo ""
  echo "   Never fetch internal/metadata endpoints without explicit allow-listing."
  exit 2
fi

if [ "$WARNED" -eq 1 ]; then
  echo "⚠️  [ssrf-pattern] Warning — potential SSRF pattern:"
  for r in "${REASONS[@]}"; do
    echo "   • $r"
  done
  echo ""
  echo "   Proceeding, but requires human review before shipping."
  exit 1
fi

exit 0
