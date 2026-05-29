---
name: language-style
description: Coding style rules for Python and Markdown — the two primary languages in this repo.
metadata:
  type: rule
  scope: project
  enforcement: soft
---

# Language Style Rules

## Python

### Naming
- Variables and functions: `snake_case`
- Classes: `PascalCase`
- Constants: `UPPER_SNAKE_CASE`
- Private members: `_leading_underscore`

### Imports
- Standard library imports first, then third-party, then local.
- One import per line; no `from module import *`.
- Use absolute imports; avoid relative imports except within the same package.

### Error Handling
- Catch specific exceptions, not bare `except:` or `except Exception:` without re-raise.
- Use `raise ... from err` to preserve exception chains.
- Avoid swallowing exceptions silently.

### Async / Sync
- Prefer synchronous code unless I/O concurrency is explicitly needed.
- If using `asyncio`, mark all async entry points clearly and do not mix sync and async arbitrarily.

### Type Hints
- Add type hints to all public function signatures.
- Use `Optional[X]` (or `X | None` in Python 3.10+) for nullable parameters.

### General
- Max line length: 100 characters.
- Use f-strings for interpolation (not `%` or `.format()`).
- Do not use mutable default arguments (`def f(x=[]):`).

## Markdown (Skill Files)

### SKILL.md Frontmatter
- Must have `name:` and `description:` keys.
- `description:` must be a single meaningful sentence or short paragraph — not a one-word label.
- Keep frontmatter at the very top of the file, no leading blank lines.

### Prose Style
- Use sentence case for headings, not title case.
- Prefer bullet lists over numbered lists unless order matters.
- Keep lines under 120 characters for readability in code review diffs.

### Skill Content
- Every skill must have a clear trigger section describing when it activates.
- Every skill must describe its output format.
- Avoid vague language ("handle appropriately", "do the right thing").
