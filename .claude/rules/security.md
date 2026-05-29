---
name: security
description: Global security rules — apply to every file, language, and context in this repo.
metadata:
  type: rule
  scope: global
  enforcement: hard
---

# Security Rules (Global)

These rules apply to every write, edit, and code generation in this repository.
No exceptions unless explicitly overridden by the user with a documented reason.

## Secrets

- NEVER hardcode API keys, tokens, passwords, or private keys in any file.
- ALWAYS use `os.environ['KEY']` or equivalent for secrets in code.
- Placeholder values are acceptable: `os.environ.get('API_KEY', '<replace-me>')`.
- `.env` files must be gitignored; never commit them.

## Input Validation

- Validate all inputs at system boundaries (user input, file reads, API responses).
- Reject or sanitise unexpected types, lengths, and character sets before use.
- Trust nothing from `sys.argv`, environment variables passed by users, or external HTTP responses.

## SQL Safety

- NEVER use string interpolation or f-strings to build SQL queries.
- Use parameterised queries: `cursor.execute("SELECT * FROM t WHERE id = ?", (user_id,))`.

## External Requests

- NEVER fetch URLs derived from user-controlled input without server-side allow-listing.
- Do not fetch RFC1918 / loopback / link-local addresses (`10.x`, `172.16–31.x`, `192.168.x`, `169.254.x`, `127.x`).
- Do not fetch `169.254.169.254` (AWS metadata), `metadata.google.internal`, or similar cloud-internal endpoints.
- Validate and canonicalise redirect targets before following.

## Logging

- NEVER log passwords, tokens, raw Authorization headers, or cookie values.
- Log sanitised summaries only; redact sensitive fields before writing to any log.

## Error Exposure

- NEVER return raw stack traces, internal file paths, or environment variable values to callers.
- Surface only user-safe error messages at API/CLI boundaries.

## SSRF / Redirect

- Validate all redirect destinations before following; reject destinations outside an explicit allow-list.
- Use DNS-based allow-listing when fetching user-provided URLs.
- Private IP detection must happen after DNS resolution, not on the raw input string.

## Authentication & Authorization

- NEVER disable CSRF protection, authentication middleware, or authorization checks.
- Always enforce authentication before any state-mutating operation.
- Authorization must be checked server-side; never rely solely on client-provided role claims.
