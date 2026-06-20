---
name: ai-review
description: 8-layer compliance-aware code review. Invoked with /ai-review.
  Activates code-reviewer skill with full payroll compliance layer.
  Blocks on Layer 3 (security) or Layer 4 (compliance) findings.
---

# /ai-review Command

Activates code-reviewer skill with payroll compliance enforcement.

## Usage

Paste the diff, file, or code block after the command:

```
/ai-review
[paste code here]
```

Or reference a file:

```
/ai-review src/services/payroll/gross-calculator.ts
```

## Review Layers

1. Logic correctness
2. Edge cases & boundaries
3. Security — BLOCK on any finding
4. Compliance (FLSA, IRS Pub 15, CCPA, multi-state) — BLOCK on any finding
5. Error handling
6. Performance
7. Test coverage
8. Readability

## Output

Full 8-layer report with APPROVE / REQUEST CHANGES / BLOCK verdict.
Critical findings listed explicitly with remediation guidance.

## Explain It Back Gate

After the review, if any finding is contested, Claude must:
1. Quote the specific code that triggered the finding
2. Explain the exact risk in plain English
3. Propose the minimal fix
4. Wait for acknowledgment before proceeding
