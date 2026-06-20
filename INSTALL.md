# SCWA Framework — Installation Guide
# Fresh install. Erase old setup. Start clean.

---

## What's in This Package

```
scwa-framework/
  INSTALL.md                    ← You are here
  global-claude/
    CLAUDE.md                   → ~/.claude/CLAUDE.md
  skills/
    karpathy-guard/SKILL.md     → ~/.claude/skills/karpathy-guard/SKILL.md
    spec-architect/SKILL.md     → ~/.claude/skills/spec-architect/SKILL.md
    systematic-debug/SKILL.md   → ~/.claude/skills/systematic-debug/SKILL.md
    tdd-enforcer/SKILL.md       → ~/.claude/skills/tdd-enforcer/SKILL.md
    code-reviewer/SKILL.md      → ~/.claude/skills/code-reviewer/SKILL.md
    fullstack-builder/SKILL.md  → ~/.claude/skills/fullstack-builder/SKILL.md
    defect-hunter/SKILL.md      → ~/.claude/skills/defect-hunter/SKILL.md
  agents/
    navigator.md                → ~/.claude/agents/navigator.md
    builder.md                  → ~/.claude/agents/builder.md
    debugger.md                 → ~/.claude/agents/debugger.md
    reviewer.md                 → ~/.claude/agents/reviewer.md
    architect.md                → ~/.claude/agents/architect.md
    qa-agent.md                 → ~/.claude/agents/qa-agent.md
  commands/
    spec.md                     → ~/.claude/commands/spec.md
    debug.md                    → ~/.claude/commands/debug.md
    ai-review.md                → ~/.claude/commands/ai-review.md
    brainstorm.md               → ~/.claude/commands/brainstorm.md
    retrospective.md            → ~/.claude/commands/retrospective.md
    chunk.md                    → ~/.claude/commands/chunk.md
  hooks/
    pre-tool-use.sh             → ~/.claude/hooks/pre-tool-use.sh
    post-tool-use.sh            → ~/.claude/hooks/post-tool-use.sh
    session-end.sh              → ~/.claude/hooks/session-end.sh
  project-template/
    CLAUDE.md                   → <project-root>/CLAUDE.md  (copy per project)
    TASKS.md                    → <project-root>/TASKS.md   (copy per project)
    DECISIONS.md                → <project-root>/DECISIONS.md (copy per project)
    .claudeignore               → <project-root>/.claudeignore (copy per project)
```

---

## Step 1 — Erase Old Setup

```bash
# Remove old ~/.claude directory completely
rm -rf ~/.claude

# Confirm it's gone
ls ~/.claude 2>/dev/null && echo "NOT GONE" || echo "Cleared"
```

---

## Step 2 — Create Directory Structure

```bash
mkdir -p ~/.claude/skills/karpathy-guard
mkdir -p ~/.claude/skills/spec-architect
mkdir -p ~/.claude/skills/systematic-debug
mkdir -p ~/.claude/skills/tdd-enforcer
mkdir -p ~/.claude/skills/code-reviewer
mkdir -p ~/.claude/skills/fullstack-builder
mkdir -p ~/.claude/skills/defect-hunter
mkdir -p ~/.claude/agents
mkdir -p ~/.claude/commands
mkdir -p ~/.claude/hooks
```

---

## Step 3 — Install Global Files

```bash
# Unzip this package first, then from inside scwa-framework/:

cp global-claude/CLAUDE.md ~/.claude/CLAUDE.md

cp skills/karpathy-guard/SKILL.md  ~/.claude/skills/karpathy-guard/SKILL.md
cp skills/spec-architect/SKILL.md  ~/.claude/skills/spec-architect/SKILL.md
cp skills/systematic-debug/SKILL.md ~/.claude/skills/systematic-debug/SKILL.md
cp skills/tdd-enforcer/SKILL.md    ~/.claude/skills/tdd-enforcer/SKILL.md
cp skills/code-reviewer/SKILL.md   ~/.claude/skills/code-reviewer/SKILL.md
cp skills/fullstack-builder/SKILL.md ~/.claude/skills/fullstack-builder/SKILL.md
cp skills/defect-hunter/SKILL.md   ~/.claude/skills/defect-hunter/SKILL.md

cp agents/navigator.md     ~/.claude/agents/navigator.md
cp agents/builder.md       ~/.claude/agents/builder.md
cp agents/debugger.md      ~/.claude/agents/debugger.md
cp agents/reviewer.md      ~/.claude/agents/reviewer.md
cp agents/architect.md     ~/.claude/agents/architect.md
cp agents/qa-agent.md      ~/.claude/agents/qa-agent.md

cp commands/spec.md          ~/.claude/commands/spec.md
cp commands/debug.md         ~/.claude/commands/debug.md
cp commands/ai-review.md     ~/.claude/commands/ai-review.md
cp commands/brainstorm.md    ~/.claude/commands/brainstorm.md
cp commands/retrospective.md ~/.claude/commands/retrospective.md
cp commands/chunk.md         ~/.claude/commands/chunk.md

cp hooks/pre-tool-use.sh  ~/.claude/hooks/pre-tool-use.sh
cp hooks/post-tool-use.sh ~/.claude/hooks/post-tool-use.sh
cp hooks/session-end.sh   ~/.claude/hooks/session-end.sh
chmod +x ~/.claude/hooks/*.sh
```

---

## Step 4 — Install Per Project

Run this once per project (from the project root):

```bash
# From your project root:
cp /path/to/scwa-framework/project-template/CLAUDE.md    ./CLAUDE.md
cp /path/to/scwa-framework/project-template/TASKS.md     ./TASKS.md
cp /path/to/scwa-framework/project-template/DECISIONS.md ./DECISIONS.md
cp /path/to/scwa-framework/project-template/.claudeignore ./.claudeignore

# Then edit CLAUDE.md — fill in project name, stack, architecture overview
```

---

## Step 5 — Verify Installation

```bash
echo "=== Global CLAUDE.md ===" && ls -la ~/.claude/CLAUDE.md
echo "=== Skills ===" && ls ~/.claude/skills/
echo "=== Agents ===" && ls ~/.claude/agents/
echo "=== Commands ===" && ls ~/.claude/commands/
echo "=== Hooks ===" && ls -la ~/.claude/hooks/
```

Expected output:
```
=== Global CLAUDE.md ===
~/.claude/CLAUDE.md

=== Skills ===
code-reviewer  defect-hunter  fullstack-builder
karpathy-guard  spec-architect  systematic-debug  tdd-enforcer

=== Agents ===
architect.md  builder.md  debugger.md
navigator.md  qa-agent.md  reviewer.md

=== Commands ===
ai-review.md  brainstorm.md  chunk.md
debug.md  retrospective.md  spec.md

=== Hooks ===
pre-tool-use.sh  post-tool-use.sh  session-end.sh
```

---

## Step 6 — First Session Test

Open Claude Code in your project directory. Type:

```
/spec Add a hello world endpoint to verify the framework is working
```

Expected: spec-architect skill activates, runs Phase 1 interrogation,
produces a spec block, waits for approval before writing any code.

If that works, the framework is installed correctly.

---

## Quick Reference Card

| To do this...              | Use this...              |
|----------------------------|--------------------------|
| Start a new feature        | `/spec [feature]`        |
| Debug an error             | `/debug [paste error]`   |
| Review code before merge   | `/ai-review [paste code]`|
| Break down a large task    | `/chunk [task]`          |
| Generate ideas             | `/brainstorm [topic]`    |
| Learn from what happened   | `/retrospective`         |
| Complex session start      | invoke `navigator` agent |
| Architecture question      | invoke `architect` agent |
| Test coverage              | invoke `qa-agent` agent  |

---

## Updating the Framework

When you learn something new that should be permanent:

1. Add it to `~/.claude/CLAUDE.md` (global identity)
2. Add it to the relevant SKILL.md (behavioral rule)
3. Add it to `DECISIONS.md` in your project (decision record)

The framework is a living document. Update it when the codebase teaches you something.
