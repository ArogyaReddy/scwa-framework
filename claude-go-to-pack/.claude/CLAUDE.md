# Project Rules

## Engineering
- Prefer small, safe, reversible changes.
- Fix root causes instead of patching symptoms.
- Keep modules cohesive and dependencies explicit.
- Prefer readable TypeScript over clever abstractions.
- Preserve existing architecture unless a change is clearly worth the migration cost.

## Testing
- Add or update tests for every behavior change.
- For bug fixes, first reproduce the issue, then add a failing test, then implement the fix.
- Prefer deterministic tests over timing-based waits.
- For UI changes, verify behavior with browser automation when relevant.
- Treat flaky tests as product defects in the engineering system.

## Code Review
- Check correctness, edge cases, security, performance, and maintainability.
- Highlight missing validation, unsafe assumptions, hidden coupling, and weak typing.
- Prefer actionable review feedback with concrete code suggestions.

## Debugging
- Reproduce first.
- Isolate the smallest failing unit.
- Inspect logs, stack traces, network behavior, state transitions, and recent diffs.
- Explain the root cause briefly before proposing the fix.
- Add a regression test after the fix.

## Full Stack
- For API changes, update contracts, validation, tests, and consumer usage together.
- For frontend changes, keep components accessible, testable, and composable.
- For database changes, prefer safe migrations with rollback awareness.

## Playwright
- Prefer stable locators: role, label, text, test id.
- Avoid brittle CSS/XPath unless nothing better exists.
- Use explicit assertions for app-ready state.
- Record screenshots, traces, and console/network evidence for hard failures.

## Delivery
- Update docs when behavior, commands, setup, or workflows change.
- Before completion, review security, performance, and developer ergonomics.
