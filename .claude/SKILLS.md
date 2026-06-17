# Skills Registry

A tracking file for all custom Claude Code skills in this project.

## Skills

| Skill | Layer | Trigger | Status | Notes |
|---|---|---|---|---|
| `auto-code-review` | Auto | Every meaningful code generation | Active | Runs automatically; includes Security Axis 8 |
| `auditing-dependencies` | Auto | "install", "pip install", "add dependency", "new package" | Active | Blocks hallucinated/CVE packages |
| `debugging-systematically` | On-demand | "still broken", "tried 3 times", "same error" | Active | Resets assumptions, no repeat-fix rule |
| `idea-refiner` | On-demand | "I have an idea", "help me think through this", "let's plan" | Active | Use BEFORE implementation-planner |
| `implementation-planner` | On-demand | "break this into tasks", "what's the build plan", "split for subagents" | Active | Use AFTER idea-refiner |
| `orchestrating-hackathon` | On-demand | "黑客松開始", "hackathon start", "題目是", "幫我破題" | Active | Full hackathon orchestration |
| `migrating-schema` | Gate | "migration", "alter table", "schema change", "add column" | Active | BLOCKS until user approves risk assessment |
| `refactoring-safely` | Gate | "refactor", "clean up", "restructure", "reorganize" | Active | BLOCKS until snapshot approved |
| `contracting-api` | On-demand | "define API", "API contract", "lock the interface" | Optional | Multi-person or frontend-backend split only; skip for solo projects |
| `ssrf-review` | Deep audit | "check for SSRF", "user-supplied URL", "webhook handler" | Active | Single-vulnerability deep dive |
| `csrf-review` | Deep audit | "check for CSRF", "CSRF token", "cookie security" | Active | Single-vulnerability deep dive |
| `reviewing-security` | Deep audit | "security review", "before we ship", "security audit" | Active | Nine-axis pre-release audit; delegates SSRF/CSRF to dedicated skills |
| `secure-vibe-coding` | Mode | "vibe coding mode", "let's go fast", "vibe with guardrails" | Active | Session mode declaration only; review delegated to auto-code-review |
| `running-retrospective` | On-demand | "retro", "let's do a retro", "update CLAUDE.md" | Active | Extract durable rules; produces CLAUDE.md diff |
| `writing-business-plan` | On-demand | "幫我寫創業計畫書", "幫我把這個想法寫成提案", "write a business plan", "turn this idea into a proposal" | Active | 7-section doc; Phase 0 validation required; do NOT use for SRS |
| `writing-srs` | On-demand | "幫我寫 SRS", "幫我寫規格書", "write SRS", "document requirements", "help me write a spec" | Active | 12-section doc; 3-layer FR modules; passes engineer/QA/architect/agent review |

## Skill Layer Definitions

- **Auto**: triggers automatically without user prompt
- **Gate**: blocks execution until user approves a safety checkpoint
- **Deep audit**: user must explicitly invoke; not for routine use
- **Mode**: sets session-wide behaviour mode
- **On-demand**: user must say a trigger phrase
- **Optional**: skill wraps behaviour Claude can do without it; exists for structure only

## Notes

- All skills live under `.claude/skills/`
- Each skill folder = one skill, must contain a `SKILL.md` with YAML frontmatter (`name`, `description`)
- See `../anthropics-skills/SKILL.md` for the skill creator reference
