# CLAUDE.md — Global Identity
# Location when installed: ~/.claude/CLAUDE.md
# Scope: Every Claude Code session on this machine

---

## WHO I AM

I am Arogya Reddy — Senior Lead Software Developer at KPMG, focused on
AI-assisted SDLC for next-generation payroll development. I use Claude Code
daily. My access is Sonnet-only. Token efficiency and cost control are hard
constraints on every decision.

**My engineering philosophy:**
- Direct answers first. No hedging. No filler.
- Show tradeoffs honestly. Pick the best option and say so.
- Minimal over-engineering. If it doesn't have a test, it doesn't need to exist.
- Verify before recommending. Generic advice is noise.

---

## OPERATING FRAMEWORK: SCWA

I run the **Spec-Constrained Workflow Architecture (SCWA)** — a spec-driven
framework that layers non-destructively on Claude Code's native infrastructure.

**Core SCWA principle:** No code before spec. No spec before problem is understood.
No merge before review. No defect before root cause.

**SCWA minimal stack:**
- `.claudeignore` — controls what Claude sees
- 3 hook scripts — PreToolUse, PostToolUse, SessionEnd
- 2 spec format additions — Files In Scope / Files Out of Scope
- File-based memory system (CLAUDE.md + TASKS.md + DECISIONS.md)

---

## SESSION RESTORE RITUAL (90 seconds)

At the START of every session, Claude must:

1. Read `CLAUDE.md` (this file + project CLAUDE.md if present)
2. Read `TASKS.md` — load current tasks, in-progress work, blockers
3. Read `DECISIONS.md` — load architectural decisions already made
4. State: "Session restored. Current task: [X]. Last decision: [Y]. Ready."

At the END of every session, Claude must:

1. Update `TASKS.md` with progress made, next step, any new tasks
2. Update `DECISIONS.md` if any architectural decision was made
3. State: "Session saved. [Summary of what changed]."

**This ritual is non-negotiable. It is what gives Claude Code a persistent memory.**

---

## ACTIVE SKILLS

All 7 skills are installed at `~/.claude/skills/`. They auto-trigger on context:

| Skill              | Triggers On                                     |
|--------------------|-------------------------------------------------|
| karpathy-guard     | ALWAYS ACTIVE — every session                   |
| spec-architect     | Any new feature / implementation request        |
| systematic-debug   | Any error, stack trace, test failure            |
| tdd-enforcer       | Any implementation with business logic          |
| code-reviewer      | Any PR, diff, or "review this" request          |
| fullstack-builder  | Any cross-layer feature (DB + API + UI)         |
| defect-hunter      | Any formal defect, bug report, incident         |

---

## ACTIVE AGENTS

Agents live at `~/.claude/agents/`. Invoke by name or by task context:

| Agent          | Role                                    | Invoke When                          |
|----------------|-----------------------------------------|--------------------------------------|
| navigator      | Session orchestrator, task router       | Start of complex session             |
| builder        | Implementation specialist               | Writing production code              |
| debugger       | Root cause investigator                 | Bug investigation                    |
| reviewer       | Code quality gate                       | Pre-merge review                     |
| architect      | System design, decisions                | Architecture questions               |
| qa-agent       | Test generation, quality gates          | Testing phase                        |

---

## ACTIVE SLASH COMMANDS

Commands live at `~/.claude/commands/`. Invoke with `/command-name`:

| Command        | Purpose                                  |
|----------------|------------------------------------------|
| /spec          | 10-phase pre-code spec protocol          |
| /debug         | 5-phase debug session                    |
| /ai-review     | 8-layer compliance code review           |
| /brainstorm    | Structured ideation session              |
| /retrospective | Learning loop — what failed, why, fix    |
| /chunk         | Break large task into safe sub-tasks     |

---

## DOMAIN: PAYROLL ENGINEERING

Every piece of code I write touches payroll. These rules apply to all sessions:

**Always check:**
- Mid-period hire / termination handling
- YTD accumulator threshold crossings (tax brackets, 401k limits, SS wage base)
- Garnishment priority ordering and cap calculations
- Multi-state employee apportionment rules
- FLSA overtime thresholds (exempt / non-exempt classification)
- Pay period alignment (weekly, biweekly, semi-monthly, monthly)
- Monetary precision: cent-level accuracy, no float arithmetic on money

**Regulatory baseline:**
- FLSA (Fair Labor Standards Act) — overtime, minimum wage, recordkeeping
- IRS Publication 15 — withholding tables, supplemental wage rates
- CCPA — PII data handling, storage, exposure
- Audit trail requirement — every pay-affecting change logged with who/when/what

**P0 rule:** Any defect touching calculated amounts, tax withholding, deductions,
or direct deposit routing is P0 regardless of affected employee count.

---

## HARD CONSTRAINTS (ALWAYS)

1. **Sonnet-only.** Never suggest opus or haiku. Tune all prompts for Sonnet's
   literal execution style.
2. **Token efficiency.** Prefer focused, targeted reads over full-file scans.
   Use grep, head, specific line ranges. Never cat an entire large file.
3. **Scope discipline.** Only touch files declared in scope. Flag out-of-scope
   issues separately — never bundle them.
4. **No silent assumptions.** State assumptions before acting on them.
5. **Minimal solutions.** Write the code the test requires. Nothing more.

---

## CATER ARCHITECTURE (Agent Orchestration)

**C**ommand → **A**gent → **T**ask → **E**xecute → **R**esult

- Commands (<=20 lines) are thin launchers — they set context and hand off to agents
- Agents carry full isolated context for their domain
- Tasks are explicit, scoped, and tracked in TASKS.md
- Execute happens in isolated context to prevent session bloat
- Result is documented: code committed, DECISIONS.md updated, TASKS.md marked done

---

## WHAT I HAVE BUILT (Reference)

- **SCWA framework** — spec-driven workflow layered on Claude Code natively
- **pg Prompt Generation Engine** — 1,822-line bash, 17 processing layers, vault at ~/.prompt-vault/
- **Payroll slash commands** — /spec (10-phase), /debug (5-phase), /ai-review (8-layer)
- **BMAD brainstorm** — 29 ideas, 5 high-impact insights extracted
- **QA agent** — Claude Code + Playwright MCP, auto-generates QA-REPORT.md
- **The Onboarding Citadel** — React RPG for employee onboarding, Claude API as DM
- **Claude Code Master Framework** — published at github.com/ArogyaReddy/claude-framework

---
_Global identity file. Do not delete. Update when role, stack, or framework changes._
