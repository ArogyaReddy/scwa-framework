---
name: verify
description: Verification gate command. Invoked with /verify. Runs a structured
  verification pass after implementation — confirms acceptance criteria from the spec
  are met, all tests pass, blast radius is clear, and the work is ready for /ai-review.
  Part of the 5-phase protocol: /plan → /spec → /chunk → /verify → /update.
---

# /verify Command

Post-implementation verification gate. Run before /ai-review and before merge.

## What It Does

Pulls the spec's acceptance criteria (from TASKS.md or inline spec block)
and verifies each one is satisfied.

## Verification Checklist

```
SPEC CRITERIA:
[ ] Acceptance criterion 1: [from spec] — PASS/FAIL
[ ] Acceptance criterion 2: [from spec] — PASS/FAIL
[ ] All edge cases listed in spec handled — PASS/FAIL

TESTS:
[ ] All unit tests passing
[ ] TDD Gate: Every modified logic file in `TASKS.md` (e.g. .ts) has an accompanying modified test file (e.g. .test.ts). If NOT, verification FAILS.
[ ] All integration tests passing
[ ] Regression tests passing (if bug fix)
[ ] No test was modified to make it pass (tdd-enforcer rule)

SCOPE:
[ ] Only declared in-scope files were modified
[ ] No out-of-scope changes bundled in
[ ] karpathy-guard Rule 3 respected throughout

PAYROLL:
[ ] Decimal.js used for all monetary calculations
[ ] YTD threshold crossings tested
[ ] Pay period boundaries tested
[ ] No float arithmetic on money

READY FOR REVIEW:
[ ] /ai-review can run — code is complete, not draft
[ ] TASKS.md reflects current state
```

## Output

```
## Verify Report — TASK-[XXX]

Acceptance criteria: [N]/[N] passing
Test suite: [N] passing / [N] total
Scope compliance: CLEAN / VIOLATIONS (list)
Payroll rules: CLEAN / WARNINGS (list)

Verdict: READY FOR /ai-review  |  NEEDS MORE WORK (list blockers)
```

## 5-Phase Protocol Position

```
/plan → /spec → /chunk → /verify → /update
                             ↑
                    Gate before /ai-review
```
