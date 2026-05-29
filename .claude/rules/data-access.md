---
name: data-access
description: Rules for file I/O and data access patterns in evaluation scripts and skill tooling.
metadata:
  type: rule
  scope: project
  enforcement: soft
---

# Data Access Rules

This project has no database. "Data access" means file I/O, API responses, and eval result files.

## File Storage

- All skill source files live under `.claude/skills/` — this is the authoritative location.
- Evaluation outputs (reports, benchmarks) go under `anthropics-skills/` or a `reports/` subdirectory.
- Do not scatter output files in the repo root.
- Temp files must be written to `tmp/` or the OS temp directory and cleaned up after use.

## Read / Write Discipline

- Scripts must not write to `.claude/skills/` unless they are explicitly a skill-authoring tool.
- Scripts must not modify `CLAUDE.md`, `.claude/settings.json`, or hook scripts without explicit user instruction.
- Read-only eval scripts must open files with `open(path, 'r')` — never open with `'w'` or `'a'` unless the script's documented purpose is to write output.

## API Response Handling

- Always validate the shape of API responses before accessing nested keys.
- Use `.get()` with defaults rather than direct dictionary access on external data.
- Log a clear error and exit gracefully if a required field is missing from an API response.

## Sensitive Data

- Evaluation inputs or outputs must not contain real API keys, user PII, or production secrets.
- If eval fixtures need API-like data, use synthetic/anonymised values.
- Mark any file containing sensitive test data with a leading comment: `# SENSITIVE — do not commit`.

## Migration / Schema Changes

- There is no database schema in this repo.
- If a skill's `SKILL.md` frontmatter schema changes (e.g., a new required key), update all existing skills in the same commit — no partial migrations.
- Document breaking schema changes in `SKILL_DESIGN_PROPOSAL.md` before implementing.

## Permission Annotations

- Evaluation scripts that read files outside the repo root must document that access in their module-level docstring.
- No script may read from `~/.claude/`, `~/.ssh/`, or other user config directories.
