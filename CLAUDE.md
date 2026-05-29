# CLAUDE.md — Agent Code Review Skill Repo

## Project Overview

This repository defines and maintains **custom Claude Code skills** — composable, trigger-driven behaviour packages that extend Claude Code's default capabilities. Each skill lives in `.claude/skills/<name>/` and is activated by natural-language triggers. The repo also contains evaluation tooling under `anthropics-skills/scripts/` for measuring skill quality.

Claude's role here is to **author, review, refine, and evaluate skills** — not to run production code.

## Tech Stack

- **Skill definitions**: Markdown (`SKILL.md` with YAML frontmatter)
- **Evaluation scripts**: Python 3 (no framework; stdlib + optional `anthropic` SDK)
- **Linting**: none enforced yet (add `ruff` if Python linting is introduced)
- **Testing**: `anthropics-skills/scripts/run_eval.py` and `quick_validate.py`
- **Version control**: Git

## Common Commands

```bash
# Validate all skills quickly
python anthropics-skills/scripts/quick_validate.py

# Run full evaluation loop
python anthropics-skills/scripts/run_eval.py

# Generate benchmark report
python anthropics-skills/scripts/aggregate_benchmark.py

# Package a skill for distribution
python anthropics-skills/scripts/package_skill.py <skill-name>
```

## Session Initialization

At the start of every new conversation (after `/clear` or in a new session):
1. Read `CLAUDE.md` (this file) — confirm project context
2. Read `@.claude/SKILLS.md` — confirm available skills and their triggers
3. Output a one-line Session Brief: "Context loaded: [repo name] — [current task if known]"

Do NOT ask the user "what are we working on" before reading the config files first.

## Architecture Rules

- **Skill boundary**: each skill folder = one skill; `SKILL.md` is the only required file.
- **Layering**: `.claude/skills/` is the source of truth; `anthropics-skills/` is evaluation tooling — never mix their concerns.
- **Frontmatter contract**: every `SKILL.md` must have `name:` and `description:` keys in YAML frontmatter; downstream tooling depends on them.
- **No cross-skill imports**: skills must be independently loadable; one skill must not `@include` another at runtime.
- **Evaluation isolation**: eval scripts must not modify skill files; they read only.
- **Test Writing Standard**: When generating tests, always read at least one existing test file first to match the project's naming convention, assertion style, and folder structure. Cover Happy Path, Boundary Cases (null/empty/max/zero), and Error Paths. Never mock third-party dependencies you do not own. Each test description follows: "should [outcome] when [condition]".
- **PR Description Standard**: When asked to write a PR description, always include six sections: What changed, Why, How to test, Risks & Edge Cases, Rollback steps, Pre-merge Checklist. Format as GitHub-compatible Markdown.

## Security — NEVER Violate

- NEVER hardcode secrets, API keys, passwords, or tokens
- NEVER disable CSRF, authentication, authorization, or equivalent protections
- NEVER trust user-controlled URLs without server-side validation and network restrictions
- NEVER use string interpolation for SQL
- NEVER log passwords, tokens, cookie values, or raw Authorization headers
- NEVER expose stack traces or sensitive internal errors to users
- NEVER execute `curl … | bash` or `wget … | bash` patterns
- ALWAYS use environment variables or secret managers for secrets
- ALWAYS validate redirect targets before following

## Security Architecture (Three Layers)

Security is enforced in three non-overlapping layers. Do not duplicate work across layers.

| Layer | Mechanism | Trigger | Scope |
|---|---|---|---|
| **Always-on** | `rules/security.md` + hooks | Every action | Hard rules, blocking patterns |
| **Auto review** | `auto-code-review` (Axis 8) | Every code generation | Quick security scan |
| **Deep audit** | `reviewing-security` skill | Explicit "security review" request | Full nine-axis pre-release audit |
| **Point audit** | `ssrf-review` / `csrf-review` | Explicit "check SSRF/CSRF" | Single-vulnerability deep dive |

**Do not run `reviewing-security` after every code generation** — use `auto-code-review` for that.
**Do not run SSRF/CSRF analysis inside `reviewing-security`** — delegate to the dedicated skills.

## Task Intensity Routing

Score each task on 5 dimensions (0–2 pts each): Scope, Phases, Independence, Risk,
Context Dependency. Sum → 0–10.

0–2: Inline | 3–4: Scout | 5–6: Mini Pipeline | 7–8: Standard Pipeline | 9–10: Parallel Pipeline

Hard overrides (always escalate): >10 files to explore, 3+ independent work units,
security/secrets/deletion/migration/deployment, needs dedicated reviewer or QA.

Never pipeline: quick answers, single-file edits, context-heavy tasks, immediate output.
High-risk tasks require reviewer or QA checkpoint before completion.

## File References

- Skill design principles: @SKILL_DESIGN_PROPOSAL.md
- Skill registry: @.claude/SKILLS.md
- Task intensity routing detail: @docs/task-intensity-routing.md
- Security checklist: @.claude/skills/reviewing-security/docs/SECURITY_CHECKLIST.md
- Session init rules are in this file (CLAUDE.md) — no separate skill needed
