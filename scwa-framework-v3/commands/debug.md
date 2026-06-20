---
name: debug
description: 5-phase structured debug session. Invoked with /debug.
  Activates systematic-debug skill. Never proposes a fix before
  Phase 2 root cause hypothesis is complete.
---

# /debug Command

Activates systematic-debug skill in full 5-phase protocol.

## Usage

Paste the error, stack trace, or test failure output after the command:

```
/debug
TypeError: Cannot read property 'amount' of undefined
  at calculateGross (payroll/gross.ts:47:23)
  at PayRunService.process (services/payrun.ts:112:18)
```

## What Happens

Phase 1: Intake — error documented, reproduction steps established
Phase 2: Root cause hypotheses — 2-3 candidates ranked by likelihood
Phase 3: Targeted investigation — specific file/line, diagnostic test
Phase 4: Minimal fix — smallest change addressing confirmed root cause
Phase 5: Verification — blast radius checked, regression test confirmed

## Output

Closes with ROOT CAUSE block + regression test + blast radius report.
