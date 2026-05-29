---
name: testing
description: Testing rules for evaluation scripts and skill validation in this repo.
metadata:
  type: rule
  scope: project
  enforcement: soft
---

# Testing Rules

## AAA Pattern

Structure every test function as:
1. **Arrange** — set up inputs, fixtures, and mocks
2. **Act** — call the unit under test
3. **Assert** — verify the output

Keep each phase visually separated with a blank line. Do not interleave arrangement and assertion.

## Async Tests

- Use `pytest-asyncio` and `@pytest.mark.asyncio` for async test functions.
- Never call `asyncio.run()` inside a test; let the fixture/runner manage the event loop.
- Every async test must have a timeout: `@pytest.mark.asyncio(timeout=30)`.

## External Call Mocking

- All HTTP calls to external APIs must be mocked in unit tests.
- Use `responses` (for `requests`) or `pytest-httpx` (for `httpx`) — not manual `unittest.mock.patch`.
- Mock at the HTTP transport layer, not at the function call level, to catch URL-construction bugs.
- Integration tests that hit the real Anthropic API must be in a separate `tests/integration/` directory and require `ANTHROPIC_API_KEY` to be set.

## Skill Validation

- `quick_validate.py` must pass for every skill before a PR merges.
- Validation checks: frontmatter has `name:` and `description:`, `name` matches folder name, no empty description.
- Adding a new skill requires a passing `quick_validate.py` run in CI.

## Coverage Target

- Core utility functions in `anthropics-skills/scripts/utils.py` must have ≥ 80% branch coverage.
- Evaluation scripts are allowed lower coverage given their LLM-dependent nature, but all data-transformation helpers must be unit tested.

## Test File Naming

- Test files: `test_<module_name>.py`
- Test functions: `test_<what_it_does>_<expected_outcome>`
- Example: `test_aggregate_benchmark_skips_missing_file`

## No False Positives

- Tests must not pass by coincidence (e.g., checking `assert result is not None` when `None` is a valid failure mode).
- Assertions must be specific: check the exact value, not just truthiness.
