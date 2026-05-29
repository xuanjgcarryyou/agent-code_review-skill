# secure-vibe-coding

Security co-pilot for AI-assisted rapid development. Enforces five non-negotiable rules inline during code generation, without slowing you down.

## When to Use

Say any of the following to activate:
- "vibe coding mode"
- "let's go fast"
- "vibe with guardrails"
- "keep me secure while we build fast"
- "secure vibe coding"

Also activates automatically at the start of sessions involving auth, database queries, HTTP clients, file uploads, or API error handlers.

## What It Does

Adds two lightweight checkpoints to every code block:

1. **Before generation** — notes which security rule applies to the zone being entered
2. **After generation** — runs a five-second self-check; flags violations inline before you see the code

## The Five Rules

| # | Rule | What It Prevents |
|---|------|-----------------|
| 1 | No hardcoded secrets | Credentials committed to git |
| 2 | No auth/CSRF bypass | Silent removal of security guards |
| 3 | No raw SQL from user input | SQL injection |
| 4 | No trust in user-supplied URLs | SSRF / credential theft |
| 5 | No internal details in error responses | Stack trace leakage |

## Difference from `reviewing-security`

| Skill | When | Scope |
|-------|------|-------|
| `secure-vibe-coding` | During generation (real-time) | 5 critical rules only |
| `reviewing-security` | Before shipping (full audit) | 9 OWASP axes |

Use both: this skill catches issues in the moment; `reviewing-security` does the pre-release deep scan.

## Files

| File | Purpose |
|------|---------|
| `SKILL.md` | Full guardrail rules and self-check protocol loaded by Claude Code |
