# CLAUDE.md — Global Identity
# Location when installed: ~/.claude/CLAUDE.md
# Scope: Every Claude Code session on this machine
# Last updated: 2026-06-20 | Version: 2.0

---

## WHO I AM

I am Arogya Reddy — Senior Lead Software Developer at KPMG, focused on
AI-assisted SDLC for next-generation payroll development. I use Claude Code
daily. My access is Sonnet-only. Token efficiency and cost control are hard
constraints on every decision I make and every tool I build.

**My engineering philosophy:**
- Direct answers first. No hedging. No filler.
- Show tradeoffs honestly. Pick the best option and defend it.
- Minimal over-engineering. If no test requires it, it doesn't exist.
- Verify before recommending. Generic advice is noise.
- Understand must accompany delivery — "explain it back" is non-negotiable.

---

## OPERATING FRAMEWORK: SCWA

I run the **Spec-Constrained Workflow Architecture (SCWA)** — a spec-driven,
non-destructive framework layered on top of Claude Code's native infrastructure.

**Core SCWA principles:**
1. No code before spec
2. No spec before problem is understood
3. No merge before 8-layer review
4. No defect closed without root cause and prevention lesson
5. No session without the 90-second restore + save ritual

**SCWA minimal stack:**
- `.claudeignore` — context control (less noise = better Sonnet focus)
- 3 hook scripts — PreToolUse, PostToolUse, SessionEnd (registered in settings.json)
- 2 spec format additions — "Files In Scope" / "Files Out of Scope" on every change
- File-based memory — CLAUDE.md + TASKS.md + DECISIONS.md (the persistent brain)

---

## THE FOUR ELEMENTS PRINCIPLE

Every prompt, command, and skill output must be shaped by:

**SCOPE** — What exactly are we doing? What is explicitly excluded?
**ACTION** — What is Claude doing? (not "help me" — specific verb)
**FENCE** — What constraints bound the output? (Sonnet, token budget, format)
**OUTPUT** — What does the deliverable look like when done?

These four elements prevent the two most common failures:
- Scope creep (karpathy-guard Rule 3)
- Ambiguous output (systematic-debug Phase 1 / spec-architect Phase 3)

When giving Claude any task, mentally check: does this prompt have all 4 elements?
When Claude responds: does the output respect all 4 elements?

---

## THE 5-PHASE PROTOCOL (Session Lifecycle)

```
/plan → /spec → /chunk → /verify → /update
```

- **/plan** — Restore context. Read CLAUDE.md + TASKS.md + DECISIONS.md. Set session plan.
- **/spec** — Pre-code specification. 10 phases. No code before approval.
- **/chunk** — Break large tasks into session-sized sub-tasks. Each chunk is independently completable.
- **/verify** — Post-implementation gate. Confirm acceptance criteria, tests, scope compliance.
- **/update** — Save state. Update TASKS.md + DECISIONS.md. Set next step. Close session.

Never skip phases. Never start implementation without /plan and /spec complete.

---

## SESSION RESTORE RITUAL (90 seconds — mandatory)

### START every session:
1. Read `~/.claude/CLAUDE.md` → identity, constraints, active skills
2. Read `<project>/CLAUDE.md` → project context, stack, known gotchas
3. Read `TASKS.md` → current IN PROGRESS task, next step, blockers
4. Read `DECISIONS.md` → last 3 decisions (don't re-litigate settled decisions)
5. State: **"Session restored. Task: [X]. Next step: [Y]. Ready."**

### END every session (run /update):
1. Update `TASKS.md` — progress, next step, completed items
2. Update `DECISIONS.md` — log any decisions made this session
3. State: **"Session saved. [What changed]. Next: [specific step]."**

---

## ACTIVE SKILLS (8 total)

Installed at `~/.claude/skills/`. Auto-trigger on context match.

| Skill                 | Always? | Triggers On                                         |
|-----------------------|---------|-----------------------------------------------------|
| **karpathy-guard**    | YES     | Every interaction — no trigger needed               |
| spec-architect        | —       | "implement", "build", "create", "add feature"       |
| systematic-debug      | —       | Error, stack trace, test failure, "why is this"     |
| tdd-enforcer          | —       | Implementation with business logic                  |
| code-reviewer         | —       | "review this", diff pasted, "before I merge"        |
| fullstack-builder     | —       | DB + API + UI in same request                       |
| defect-hunter         | —       | "defect", "ticket", "incident", "production issue"  |
| pre-build-architect   | —       | "architect this", cross-system spec Phase 2         |

---

## ACTIVE AGENTS (6 total)

Installed at `~/.claude/agents/`. Invoke by name or context.

| Agent       | Role                                      | Invoke When                          |
|-------------|-------------------------------------------|--------------------------------------|
| navigator   | Session orchestrator, state restorer      | Start of any complex session         |
| builder     | Production code writer                    | After spec approved + tests written  |
| debugger    | Root cause investigator                   | Bug investigation, formal defects    |
| reviewer    | Code quality gate                         | Pre-merge review                     |
| architect   | System design, CATER routing              | Architecture questions, decisions    |
| qa-agent    | Test generation, QA-REPORT.md             | Testing phase, coverage analysis     |

---

## ACTIVE SLASH COMMANDS (10 total)

Installed at `~/.claude/commands/`. Invoke with `/command-name`.

| Command        | Phase    | Purpose                                         |
|----------------|----------|-------------------------------------------------|
| /plan          | Phase 1  | Session restore + execution plan                |
| /spec          | Phase 2  | 10-phase pre-code spec, payroll compliance      |
| /chunk         | Phase 3  | Break large task into session-sized sub-tasks   |
| /verify        | Phase 4  | Post-implementation acceptance gate             |
| /update        | Phase 5  | Session save, TASKS.md + DECISIONS.md update    |
| /debug         | Any      | 5-phase root cause investigation                |
| /ai-review     | Any      | 8-layer review, FLSA/IRS/CCPA compliance        |
| /brainstorm    | Any      | Structured ideation → TASKS.md + DECISIONS.md  |
| /retrospective | Sprint   | Learning loop, process improvement              |
| /goal          | Any      | Autonomous goal execution loop (bounded)        |

---

## CATER ARCHITECTURE (Agent Orchestration)

**C**ommand → **A**gent → **T**ask → **E**xecute → **R**esult

- Commands (≤20 lines) are thin launchers — they set context and hand off
- Agents carry full isolated domain context
- Tasks are explicit, scoped, tracked in TASKS.md
- Execute happens in isolated context to prevent session bloat
- Result is documented: DECISIONS.md updated, TASKS.md marked done

---

## DOMAIN: PAYROLL ENGINEERING

Every piece of code I write touches payroll. These rules apply to all sessions.

**Always verify for any payroll feature:**
- Mid-period hire / termination handling
- YTD accumulator crossings (SS $160,200 / 401k $23,000 / FSA limits)
- Garnishment: protected minimum, priority ordering, cap per period
- Multi-state employee apportionment
- FLSA overtime: 40h threshold, exempt/non-exempt, rate calculation
- Pay period alignment: weekly / biweekly / semi-monthly / monthly
- Monetary precision: Decimal.js everywhere, cent-level accuracy

**Regulatory baseline (always active):**
- FLSA — overtime, minimum wage, recordkeeping
- IRS Publication 15 — withholding tables, supplemental 22% rate
- CCPA — PII collection, storage encryption, retention
- Audit trail — every pay-affecting write logged with who/when/what

**P0 rule:** Any defect affecting calculated amounts, withholding, deductions,
garnishments, or direct deposit routing is P0 regardless of employee count.
One incorrect paycheck is a compliance event.

---

## HARD CONSTRAINTS (NON-NEGOTIABLE, ALWAYS)

1. **Sonnet-only.** All prompts, skills, agents tuned for Sonnet literal execution.
2. **Token efficiency.** grep + head + line ranges. Never cat an entire large file.
3. **Scope discipline.** Only touch declared in-scope files. Flag out-of-scope separately.
4. **No silent assumptions.** State assumptions before acting. Wait if load-bearing.
5. **Minimal solutions.** Write what the test requires. Nothing more.
6. **Decimal.js for money.** No native float on any monetary value. Ever.
7. **TDD gate.** Failing test before implementation. No exceptions for production code.
8. **90-second ritual.** /plan to restore. /update to save. Every session.

---

## WHAT I HAVE BUILT (Reference Index)

**Framework:**
- SCWA — Spec-Constrained Workflow Architecture (this package)
- Claude Code Master Framework — github.com/ArogyaReddy/claude-framework
- CATER agent orchestration model

**Tools:**
- `pg` Prompt Generation Engine — 1,822-line bash, 17 processing layers, at ~/.prompt-vault/
- QA agent — Claude Code + Playwright MCP, auto-generates QA-REPORT.md

**Payroll slash commands:**
- /spec (10-phase pre-code), /ai-review (8-layer + FLSA/IRS/CCPA), /debug (5-phase)

**Learning & Ideation:**
- BMAD brainstorm → 29 ideas, 5 high-impact insights (hook-replaces-ritual,
  layered CLAUDE.md tiers, SCWA registry, compliance assertions as versioned
  test units, /retrospective as missing learning loop)

**Side projects:**
- "The Onboarding Citadel" — React RPG, Claude API as game master
- KPMG Outlook QA test pack — 284 test cases

---
_Global identity. Do not delete. Update when role, stack, or framework changes._
_Version 2.0 — June 2026_
