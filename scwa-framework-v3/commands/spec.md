---
name: spec
description: 10-phase pre-code specification protocol for payroll features.
  Invoked with /spec. Activates spec-architect skill in full depth.
  Use before implementing any non-trivial feature.
---

# /spec Command

Activates spec-architect skill with full 10-phase payroll depth.

## Phases

1. **Problem statement** — what is wrong or missing, in one sentence
2. **Caller analysis** — who triggers this (user, cron, event, API, webhook)
3. **Data model impact** — which entities change, which stay the same
4. **Edge case inventory** — empty, null, boundary, concurrent, failure cases
5. **Payroll compliance check** — FLSA, IRS Pub 15, CCPA, multi-state, YTD
6. **Architecture decision** — one recommended approach with tradeoffs stated
7. **Files in scope** — explicit list of files that will be modified
8. **Files out of scope** — explicit list of files that will NOT be touched
9. **Acceptance criteria** — checkable, binary pass/fail list
10. **Spec approval gate** — STOP. Wait for "approved" before any code.

## Output

Writes approved spec to TASKS.md as a new queued task.
Logs architecture decision to DECISIONS.md if one was made.

## Usage

```
/spec Add garnishment cap calculation for child support orders
/spec Build mid-period hire proration for salaried employees
/spec Create pay stub PDF generation endpoint
```
