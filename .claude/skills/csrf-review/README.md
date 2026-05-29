# csrf-review

Dedicated CSRF (Cross-Site Request Forgery) vulnerability scanner for endpoints, cookie configuration, and CORS setup.

## When to Use

Say any of the following to activate:
- "check for CSRF"
- "CSRF token"
- "is my API CSRF-safe"
- "cookie security"
- "SameSite"
- "form submission security"

Also activates when reviewing POST/PUT/PATCH/DELETE endpoints, session cookie configuration, or CORS middleware setup.

## What It Checks

Five phases targeting every layer of CSRF defence:

1. **Endpoint Inventory** — identifies state-mutating routes and their auth type
2. **CSRF Token Validation** — checks middleware and per-endpoint decorators (Django, FastAPI, Express, Rails, Spring)
3. **SameSite Cookie Attributes** — verifies `Strict`/`Lax`, `HttpOnly`, `Secure` flags
4. **CORS Configuration** — flags wildcard-with-credentials and `null`-origin misconfigs
5. **Double-Submit / Custom Header** — validates SPA token patterns

## Output

A findings table per endpoint plus severity-rated remediation with code snippets.

## Ship Gate

| Result | Action |
|--------|--------|
| CRITICAL | Block release |
| HIGH | Fix before shipping this sprint |
| MEDIUM | Fix in next version |
| CLEAR | Safe to ship |

## Why CSRF Matters for Cookie-Auth APIs

A victim visiting `evil.com` triggers a hidden form/fetch to your API. The browser
automatically sends the victim's session cookie — your server can't tell the
difference from a legitimate request. `SameSite=Strict` is the strongest single-layer
defence; CSRF tokens are required when `SameSite=None` is needed.

## Files

| File | Purpose |
|------|---------|
| `SKILL.md` | Full audit protocol loaded by Claude Code |
