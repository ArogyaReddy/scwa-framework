# Skill Chain Guide
# How skills, agents, and commands wire together for each workflow

---

## The Master Chain (Full Feature Lifecycle)

```
User request
     │
     ▼
/plan ──────────── Restore context (CLAUDE.md + TASKS.md + DECISIONS.md)
     │
     ▼
/spec ──────────── spec-architect skill (10 phases, payroll compliance)
     │              └─ pre-build-architect skill (6-layer map for complex features)
     │              └─ STOP: wait for approval
     ▼
/chunk ─────────── Break into session-sized sub-tasks → TASKS.md
     │
     ▼
[For each chunk:]
     │
     ├── tdd-enforcer ── Red: write failing tests
     │
     ├── builder agent ── Green: minimal implementation
     │
     ├── tdd-enforcer ── Refactor: improve without breaking
     │
     ▼
/verify ────────── Acceptance criteria check + scope compliance
     │
     ▼
/ai-review ─────── code-reviewer skill (8 layers, FLSA/IRS/CCPA)
     │              └─ BLOCK if Layer 3/4 finding
     ▼
/update ────────── Save state (TASKS.md + DECISIONS.md)
```

---

## Debug Chain (Bug Investigation)

```
Error / failure
     │
     ▼
/debug ─────────── systematic-debug skill (5 phases)
     │              Phase 1: Intake + reproduction
     │              Phase 2: Root cause hypothesis (2–3 candidates)
     │              Phase 3: Targeted investigation (specific file/line)
     │              Phase 4: Minimal fix (smallest change)
     │              Phase 5: Verification + blast radius
     │
     ▼
[If formal defect / ticket:]
defect-hunter ───── Triage → Isolate → Fix → Verify → Closure Report
     │              └─ Closure report → DECISIONS.md DEFECT LEARNINGS
     ▼
/ai-review ─────── Review the fix before merge
     │
     ▼
/update ────────── Log defect learning + mark task complete
```

---

## Architecture Decision Chain

```
Architecture question
     │
     ▼
architect agent ─── State problem → options → recommendation
     │
     ▼
pre-build-architect ─ 6-layer map for implementation impact
     │
     ▼
DECISIONS.md ──────── Log decision immediately
     │
     ▼
TASKS.md ───────────── Create implementation task
     │
     ▼
/spec ──────────────── Begin implementation spec
```

---

## Autonomous Goal Chain

```
/goal [bounded objective]
     │
     ▼
navigator agent ─── Plan + chunk the goal
     │
     ▼
[Loop for each chunk:]
     ├── /plan (context restore)
     ├── /spec (if not specced)
     ├── builder agent (implementation)
     ├── tdd-enforcer (gate)
     ├── /verify (acceptance check)
     │
     ├── STOP CONDITIONS:
     │   ├── Ambiguity → surface decision, wait
     │   ├── Out-of-scope → report, stop
     │   └── P0 risk → immediate stop, escalate
     │
     └── Next chunk or goal complete
     │
     ▼
/update ─────────── Save all progress
```

---

## Skill Trigger Quick Map

| If Claude is about to...        | Skill that activates         |
|--------------------------------|------------------------------|
| Write ANY code                 | karpathy-guard (always)      |
| Implement a new feature        | spec-architect               |
| Write complex multi-layer code | pre-build-architect          |
| Write business logic           | tdd-enforcer                 |
| Fix a bug                      | systematic-debug             |
| Close a formal defect          | defect-hunter                |
| Review a PR or diff            | code-reviewer                |
| Build across DB+API+UI         | fullstack-builder            |

---

## Hook Chain (automatic, every session)

```
Tool call attempted
     │
     ▼
pre-tool-use.sh ─── Production path guard (BLOCK if hit)
                ─── Scope guard (WARN if out-of-scope)
                ─── Money type guard (WARN if float on money)
     │
[Tool executes]
     │
     ▼
post-tool-use.sh ── TDD gate reminder (if src/ file written)
                ─── Decision capture reminder (if arch signal)
                ─── Failed command alert (if exit != 0)
     │
[Session ends]
     │
     ▼
session-end.sh ──── TASKS.md update reminder
               ──── DECISIONS.md update reminder
               ──── Required save output prompt
```

---

## What Each File Owns

| File            | Owns                                          | Updated                    |
|-----------------|-----------------------------------------------|----------------------------|
| ~/.claude/CLAUDE.md | Identity, constraints, skills, agents     | Manually when role changes |
| project/CLAUDE.md   | Project context, stack, gotchas           | When architecture changes  |
| TASKS.md            | Active work queue, current task, next step| Every session (mandatory)  |
| DECISIONS.md        | All architectural + process decisions     | When any decision is made  |
| .claudeignore       | Context control (what Claude sees)        | When project structure changes |
