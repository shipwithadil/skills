# Testing Guide (Pure-Logic, Backend & API Slices)

Load this guide **only** when a ticket builds pure logic, data transformations, backend services, or API route handlers. Do not force heavy UI snapshot harnesses on layout-only tickets unless the ticket explicitly requires them.

## 1. Core Test Rules

- **Test real behavior:** Exercise the actual function/handler with realistic inputs and verify returned values, status codes, or state mutations.
- **No tautological assertions:** Never write tests that only assert a mocked return value equals itself or that a constant equals a constant.
- **No mock drift:** When mocking a dependency (database client, external API), keep mock input/output shapes strictly matched to the real module signature and types.
- **Cover failure paths:** Include at least one happy path and one edge or invalid-input/error path per slice.

## 2. Targeted Execution

1. Run only the targeted test file(s) for this slice (or the project's test runner command from `package.json`) so feedback stays fast.
2. Verify every test fails if the core condition is broken (never weaken assertions or skip failing cases to get green output).
3. Keep test data synthetic and mask any env placeholders as `<REDACTED_PLACEHOLDER>`.
