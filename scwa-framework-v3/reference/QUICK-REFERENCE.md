# SCWA Framework v2.0 — Quick Reference
# Print this. Keep it next to your keyboard.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  THE 5-PHASE PROTOCOL (every session, every feature)

  /plan → /spec → /chunk → /verify → /update

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## SESSION RITUAL (90 seconds — non-negotiable)

START:  /plan  →  reads CLAUDE.md + TASKS.md + DECISIONS.md
                  states: "Task: [X]. Next: [Y]. Ready."

END:    /update  →  updates TASKS.md + DECISIONS.md
                    states: "Saved. [What changed]. Next: [step]."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## 10 COMMANDS

/plan          Phase 1  Session restore + execution plan
/spec          Phase 2  10-phase pre-code spec (payroll compliance built in)
/chunk         Phase 3  Break large task into session-sized sub-tasks
/verify        Phase 4  Post-implementation acceptance gate
/update        Phase 5  Save state — TASKS.md + DECISIONS.md

/debug         Any      5-phase root cause (paste error after command)
/ai-review     Any      8-layer review, FLSA/IRS/CCPA compliance gate
/brainstorm    Any      Structured ideation → TASKS.md + DECISIONS.md
/retrospective Sprint   Learning loop → process improvements
/goal          Any      Autonomous bounded goal execution loop

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## 8 SKILLS — AUTO-TRIGGER MAP

karpathy-guard     ALWAYS ON — every interaction
spec-architect     "implement", "build", "create", "add feature"
systematic-debug   Error/stack trace/test failure/"why is this failing"
tdd-enforcer       Business logic implementation
code-reviewer      "review this", diff pasted, "before I merge"
fullstack-builder  DB + API + UI in same request
defect-hunter      "defect", "ticket", "incident", "production issue"
pre-build-architect "architect this", cross-system Phase 2

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## 6 AGENTS

navigator      Start of complex session — restore + route
builder        Write production code (needs spec + tests first)
debugger       Root cause investigation (ad-hoc + formal)
reviewer       Pre-merge code quality gate
architect      System design + CATER routing + decisions
qa-agent       Test generation + QA-REPORT.md

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## THE FOUR ELEMENTS (every prompt)

SCOPE    What exactly? What is excluded?
ACTION   Specific verb — not "help me"
FENCE    Constraints (Sonnet, token budget, format)
OUTPUT   What does done look like?

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## 8 HARD RULES (always, no exceptions)

1. No code before spec
2. No implementation before failing tests
3. No fix before confirmed root cause
4. No merge before 8-layer review
5. No silent assumptions (state before acting)
6. No out-of-scope changes (flag separately)
7. No float arithmetic on money (Decimal.js always)
8. No session without /plan + /update ritual

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## PAYROLL EDGE CASE CHECKLIST

□ Mid-period hire / termination
□ YTD threshold crossings (SS $160,200 / 401k $23k)
□ Garnishment: protected min, cap, priority order
□ Multi-state: apportionment, state rules
□ FLSA: exempt/non-exempt, 40h OT threshold
□ Pay period: weekly/biweekly/semi-monthly/monthly
□ Decimal.js: cent-level precision throughout
□ Audit trail: who/when/what on every pay write

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## FILE LOCATIONS

~/.claude/CLAUDE.md       Global identity + constraints
~/.claude/skills/         8 SKILL.md files
~/.claude/agents/         6 agent personas
~/.claude/commands/       10 slash commands
~/.claude/hooks/          3 hook scripts
~/.claude/settings.json   Hook registration (required)

<project>/CLAUDE.md       Project brain
<project>/TASKS.md        Active work queue
<project>/DECISIONS.md    Architecture decision record
<project>/.claudeignore   Context control

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## CATER MODEL

Command → Agent → Task → Execute → Result

Commands = thin launchers (≤20 lines)
Agents   = domain context carriers
Tasks    = explicit, scoped, in TASKS.md
Execute  = isolated context
Result   = DECISIONS.md + TASKS.md updated
