# SCWA Framework — Quick Reference
# Print this. Pin it. Keep it next to your keyboard.

---

## THE 90-SECOND SESSION RITUAL

### START every session:
1. `Read ~/.claude/CLAUDE.md` → who am I, what are my constraints
2. `Read CLAUDE.md` (project) → what project, what stack, what gotchas  
3. `Read TASKS.md` → what am I working on, what's next
4. `Read DECISIONS.md` → what was already decided (don't re-litigate)
5. Say: **"Session restored. Task: [X]. Next: [Y]. Ready."**

### END every session:
1. Update `TASKS.md` → mark progress, set next step
2. Update `DECISIONS.md` → log any decision made
3. Say: **"Session saved. [What changed]. Next: [specific step]."**

---

## SKILLS — AUTO-TRIGGER REFERENCE

| Skill              | Auto-triggers on...                                  |
|--------------------|------------------------------------------------------|
| **karpathy-guard** | EVERYTHING. Always on.                               |
| spec-architect     | "implement", "build", "add feature", "create"        |
| systematic-debug   | Error message, stack trace, test failure, "why is"   |
| tdd-enforcer       | "write tests", implementation with business logic    |
| code-reviewer      | "review this", "before I merge", diff pasted         |
| fullstack-builder  | DB + API + UI in same request                        |
| defect-hunter      | "defect", "ticket", "incident", "production issue"   |

---

## COMMANDS — TYPE TO INVOKE

```
/spec [feature]        — 10-phase pre-code spec, payroll compliance included
/debug [error]         — 5-phase root cause investigation
/ai-review [code]      — 8-layer review, FLSA/IRS/CCPA compliance layer
/chunk [large task]    — break into safe sub-tasks for TASKS.md
/brainstorm [topic]    — structured ideation → TASKS.md + DECISIONS.md output
/retrospective         — learning loop, process improvements → DECISIONS.md
```

---

## AGENTS — CONTEXT TO INVOKE

```
navigator    — start of complex session, route work, restore state
builder      — writing production code (needs spec + failing tests first)
debugger     — root cause investigation (formal or ad-hoc)
reviewer     — pre-merge code review gate
architect    — system design, technology decisions, CATER routing
qa-agent     — test generation, coverage analysis, QA-REPORT.md
```

---

## THE HARD RULES (ALWAYS)

1. **No code before spec** (spec-architect)
2. **No implementation before failing tests** (tdd-enforcer)
3. **No fix before root cause** (systematic-debug)
4. **No merge before 8-layer review** (code-reviewer)
5. **No silent assumptions** (karpathy-guard Rule 1)
6. **No out-of-scope changes** (karpathy-guard Rule 3)
7. **No float arithmetic on money** (Decimal.js always)
8. **No session without restore + save ritual**

---

## PAYROLL EDGE CASE CHECKLIST

Always verify for payroll features:
- [ ] Mid-period hire / termination
- [ ] YTD threshold crossings (SS $160,200, 401k $23,000)
- [ ] Garnishment: protected minimum, cap, priority order
- [ ] Multi-state: apportionment, state-specific rules
- [ ] FLSA: exempt/non-exempt, 40h threshold, rate
- [ ] Pay period alignment: weekly/biweekly/semi-monthly/monthly
- [ ] Monetary precision: Decimal.js, cent-level accuracy
- [ ] Audit trail: who/when/what on every pay-affecting write

---

## CATER MODEL (agent orchestration)

**C**ommand → **A**gent → **T**ask → **E**xecute → **R**esult

- Commands are thin launchers (<20 lines)
- Agents carry domain context
- Tasks live in TASKS.md (explicit, scoped)
- Execute in isolated context
- Result documented: DECISIONS.md + TASKS.md updated

---

## FILE LOCATIONS

```
~/.claude/
  CLAUDE.md              ← Global identity (you + constraints + framework)
  skills/                ← 7 SKILL.md files
  agents/                ← 6 agent personas
  commands/              ← 6 slash commands
  hooks/                 ← 3 SCWA hook scripts

<project>/
  CLAUDE.md              ← Project brain (stack + architecture + gotchas)
  TASKS.md               ← Active work queue (restored every session)
  DECISIONS.md           ← Architecture decisions (append-only)
  .claudeignore          ← Context control (less noise = better focus)
```
