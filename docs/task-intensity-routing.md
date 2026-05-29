# Task Intensity Routing — Subagent Trigger Guidelines

Guides the main agent in evaluating task complexity before deciding whether to handle inline or escalate to a scout/planner subagent.

---

## 1. Pre-Assessment Dimensions (0–2 pts each)

| Dimension | 0 | 1 | 2 |
|---|---|---|---|
| **Scope** | Single file or function | 2–5 files, one module | Cross-module or cross-repo |
| **Phases** | Single step | 2–3 sequential steps | 4+ steps or branching paths |
| **Independence** | Fully self-contained | Some shared state | Heavy cross-cutting concerns |
| **Risk** | Read-only / trivially reversible | Modifies existing behaviour | Deletes, migrates, or deploys |
| **Context Dependency** | All context in current message | Needs 1–2 file reads | Requires broad codebase exploration |

Sum the five scores → **0–10 total**.

---

## 2. Score → Mode Routing Table

| Score | Mode | Behaviour |
|---|---|---|
| 0–2 | **Inline** | Handle directly in this turn, no subagent |
| 3–4 | **Scout** | Spawn a read-only Explore subagent; synthesise findings inline |
| 5–6 | **Mini Pipeline** | Scout + one implementation subagent; report back before executing |
| 7–8 | **Standard Pipeline** | Planner subagent → implementation subagent(s) → reviewer subagent |
| 9–10 | **Parallel Pipeline** | Planner → multiple parallel implementation subagents → reviewer |

---

## 3. Hard Override Conditions

Even if the score is low, **always escalate at least one level** when any of the following apply:

- Estimated exploration requires reading **more than 10 files**
- Task can be split into **3 or more independent work units**
- Involves **security, secrets, permissions, data deletion, migration, deployment, or high-risk refactor**
- Requires a **dedicated reviewer or QA pass**

---

## 4. When NOT to Start a Pipeline

Do not spawn a subagent pipeline for:

- Simple clarification questions
- Single-file modifications with no side effects
- Tasks that rely heavily on current conversation context (passing that context to a cold subagent is lossy)
- Tasks requiring **immediate, synchronous output** (user is waiting for a quick answer)

---

## 5. High-Risk Warning

> High-risk tasks (score ≥ 7 **or** any hard override involving security/data/deployment) must **never** be delivered from a single implementation context alone.
> At minimum, add a reviewer subagent or a QA checkpoint before marking the task complete.

---

## 6. Quick Reference Card — paste into CLAUDE.md

```
## Task Intensity Routing

Score each task on 5 dimensions (0–2 pts each): Scope, Phases, Independence, Risk,
Context Dependency. Sum → 0–10.

0-2: Inline  |  3-4: Scout  |  5-6: Mini Pipeline  |  7-8: Standard Pipeline  |  9-10: Parallel Pipeline

Hard overrides (always escalate):
- >10 files to explore
- 3+ independent work units
- Security / secrets / deletion / migration / deployment
- Needs dedicated reviewer or QA

Never pipeline: quick answers, single-file edits, context-heavy tasks, immediate output.
High-risk tasks require reviewer or QA checkpoint before completion.
```
