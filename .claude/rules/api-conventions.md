---
name: api-conventions
description: Conventions for the skill authoring API — SKILL.md schema, trigger contracts, and output shape.
metadata:
  type: rule
  scope: project
  enforcement: hard
---

# Skill API Conventions

This repository's "API" is the SKILL.md contract — the interface between skill authors and the Claude Code harness. Treat it like a versioned schema.

## SKILL.md Schema

Every `SKILL.md` must satisfy:

```yaml
---
name: <kebab-case-slug>        # required; matches the folder name exactly
description: >                 # required; used for trigger matching and skill selection
  <multi-line description that includes trigger phrases>
---
```

- `name` must exactly match the parent directory name.
- `description` must include enough trigger phrases for Claude to activate it without ambiguity.
- No other frontmatter keys are required, but `version:` and `author:` are allowed.

## Trigger Contract

- Every skill must define explicit trigger phrases in its `description:` — either inline or in a `## Triggers` section.
- Triggers must be unambiguous: a skill must not fire on phrases that should activate a different skill.
- Over-broad triggers (e.g., "any code question") are not allowed.

## Output Shape

- Each skill must document its expected output format in a `## Output` or `## What it produces` section.
- Output must be deterministic in structure (e.g., always produces a checklist, always produces a brief, etc.).
- Variable content is fine; variable structure is not.

## Auth / Authorization (Evaluation Scripts)

- Evaluation scripts that call the Anthropic API must read credentials from `ANTHROPIC_API_KEY` environment variable only.
- Never embed model IDs as magic strings outside of a single named constant or config file.
- Scripts must not request more API permissions than they need.

## Router Boundary

- Skills must not modify project files outside of their documented scope.
- Skills must not call other skills programmatically — they are composed by the user at the conversation level, not by code.
- Evaluation scripts (`anthropics-skills/scripts/`) must not modify `.claude/skills/` files.
