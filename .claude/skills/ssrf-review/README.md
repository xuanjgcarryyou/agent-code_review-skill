# ssrf-review

Dedicated SSRF (Server-Side Request Forgery) vulnerability scanner for code that makes outbound HTTP calls.

## When to Use

Say any of the following to activate:
- "check for SSRF"
- "is this URL safe"
- "user-supplied URL"
- "review this webhook handler"
- "external HTTP call"

Also activates automatically when reviewing code that uses `requests`, `httpx`, `aiohttp`, `fetch`, `axios`, or `urllib` with a URL that may come from user input.

## What It Checks

Runs four phases on your code:

1. **Locate** — finds every HTTP client call
2. **Classify** — determines whether the URL origin is user-controlled
3. **Mitigations** — verifies all five are present for each risky call:
   - Scheme allowlist (`https` only)
   - Host allowlist or domain suffix pattern
   - Private IP range block (catches DNS rebinding)
   - `allow_redirects=False`
   - `verify=True` (TLS certificate validation)
4. **Report** — severity-rated findings with exploit path and remediation

## Ship Gate

| Result | Action |
|--------|--------|
| CRITICAL | Block release |
| HIGH | Fix before shipping this sprint |
| MEDIUM | Fix in next version |
| CLEAR | Safe to ship |

## Why SSRF Is Dangerous

An unvalidated `requests.get(user_url)` lets an attacker redirect your server to:
- AWS/GCP/Azure metadata endpoint → instant IAM credential theft
- Internal microservices behind your firewall
- Private databases and admin APIs

## Files

| File | Purpose |
|------|---------|
| `SKILL.md` | Full audit protocol loaded by Claude Code |
