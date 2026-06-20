# DECISIONS.md — Architectural Decision Record
# Location: <project-root>/DECISIONS.md
# Updated: When any architectural, design, or significant technical decision is made

---

## How to Use This File

Every decision logged here must answer three questions:
1. **What was decided?** (the outcome)
2. **Why?** (the reasoning — tradeoffs considered)
3. **What does this prevent?** (what future Claude sessions must NOT undo)

Decisions are append-only. Never delete a past decision.
If a decision is reversed, add a new entry referencing the old one.

---

## DECISION LOG

---

### DEC-001: [Decision Title]
**Date:** [YYYY-MM-DD]
**Made by:** Arogya Reddy + Claude Code
**Task context:** TASK-XXX

**Decision:**
[One clear sentence stating what was decided]

**Reasoning:**
[2–4 sentences. What options were considered, why this one won,
what tradeoff was accepted.]

**Constraints this enforces:**
[What future sessions must respect because of this decision.
E.g., "All monetary calculations must use Decimal.js, never native float."]

**Reversibility:** [Easy / Hard / Irreversible]

---

## ARCHITECTURE DECISIONS (Standing)

These are settled. They do not need to be re-litigated in future sessions.

### ARCH-001: Sonnet-Only Model Constraint
All Claude Code sessions use claude-sonnet only. No opus. No haiku.
Reason: cost control and token efficiency are hard constraints at KPMG.
All prompts and skills are tuned for Sonnet's literal execution style.

### ARCH-002: File-Based Memory System
Project state is maintained through CLAUDE.md + TASKS.md + DECISIONS.md.
Claude Code has no native memory between sessions. These files ARE the memory.
The 90-second restore/save ritual is mandatory in every session.

### ARCH-003: SCWA Non-Destructive Layering
SCWA adds behavior on top of Claude Code's native infrastructure.
It does NOT replace .claude/commands/, agents/, or hooks/ conventions.
New framework features are added as skills or commands, never as CLAUDE.md bloat.

### ARCH-004: Scope Declaration Before Every Change
Every code change must declare files in scope and files out of scope
before the first file is written. This is enforced by spec-architect skill
and karpathy-guard's Rule 3. No exceptions.

### ARCH-005: Money Uses Decimal.js
All monetary arithmetic uses Decimal.js. Native JavaScript float is forbidden
for any value representing currency, tax, deduction, or wage.
This was decided after a rounding error in biweekly proration (see DEC-TBD).

### ARCH-006: TDD Gate Before Implementation
No production code is written before a failing test exists.
This is enforced by the tdd-enforcer skill.
Exploratory scripts and one-time migrations are the only exception.

---

## DEFECT LEARNINGS

<!-- Populated by defect-hunter skill, Phase 5 closure reports -->

### DEF-001: [Defect Title]
**Date closed:** [Date]
**Root cause:** [One sentence]
**Prevented by:** [What spec/test/review gap allowed this through]
**Fix:** [What was changed]

---
_Append-only record. Updated by Claude when decisions are made. Never delete entries._
