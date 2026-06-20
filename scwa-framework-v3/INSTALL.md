# SCWA Framework v2.0 — Installation Guide
# Time to install: ~10 minutes
# Erase your old setup. Start completely clean. Follow every step.

---

## WHAT'S IN THIS PACKAGE

```
scwa-framework/
  INSTALL.md                          ← You are here
  install.sh                          ← One-command install script
  global-claude/
    CLAUDE.md                         → ~/.claude/CLAUDE.md
  skills/ (8 skills)
    karpathy-guard/SKILL.md           → ~/.claude/skills/karpathy-guard/
    spec-architect/SKILL.md           → ~/.claude/skills/spec-architect/
    systematic-debug/SKILL.md         → ~/.claude/skills/systematic-debug/
    tdd-enforcer/SKILL.md             → ~/.claude/skills/tdd-enforcer/
    code-reviewer/SKILL.md            → ~/.claude/skills/code-reviewer/
    fullstack-builder/SKILL.md        → ~/.claude/skills/fullstack-builder/
    defect-hunter/SKILL.md            → ~/.claude/skills/defect-hunter/
    pre-build-architect/SKILL.md      → ~/.claude/skills/pre-build-architect/
  agents/ (6 agents)
    navigator.md / builder.md / debugger.md
    reviewer.md / architect.md / qa-agent.md
  commands/ (10 commands)
    plan.md / spec.md / chunk.md / verify.md / update.md
    debug.md / ai-review.md / brainstorm.md / retrospective.md / goal.md
  hooks/ (3 scripts — JSON stdin format, Claude Code native)
    pre-tool-use.sh
    post-tool-use.sh
    session-end.sh
  project-template/ (copy to each project root)
    CLAUDE.md / TASKS.md / DECISIONS.md / .claudeignore
  reference/
    QUICK-REFERENCE.md
    SKILL-CHAIN-GUIDE.md
  README.md
```

---

## OPTION A — ONE-COMMAND INSTALL (Recommended)

```bash
cd /path/to/scwa-framework
chmod +x install.sh
./install.sh
```

The script handles everything below automatically.

---

## OPTION B — MANUAL INSTALL (Step by Step)

### Step 1 — Erase Old Setup

```bash
rm -rf ~/.claude
ls ~/.claude 2>/dev/null && echo "ERROR: not cleared" || echo "✅ Cleared"
```

### Step 2 — Create Directory Structure

```bash
mkdir -p ~/.claude/skills/karpathy-guard
mkdir -p ~/.claude/skills/spec-architect
mkdir -p ~/.claude/skills/systematic-debug
mkdir -p ~/.claude/skills/tdd-enforcer
mkdir -p ~/.claude/skills/code-reviewer
mkdir -p ~/.claude/skills/fullstack-builder
mkdir -p ~/.claude/skills/defect-hunter
mkdir -p ~/.claude/skills/pre-build-architect
mkdir -p ~/.claude/agents
mkdir -p ~/.claude/commands
mkdir -p ~/.claude/hooks
```

### Step 3 — Install Global CLAUDE.md

```bash
cp global-claude/CLAUDE.md ~/.claude/CLAUDE.md
```

### Step 4 — Install Skills

```bash
cp skills/karpathy-guard/SKILL.md    ~/.claude/skills/karpathy-guard/SKILL.md
cp skills/spec-architect/SKILL.md    ~/.claude/skills/spec-architect/SKILL.md
cp skills/systematic-debug/SKILL.md  ~/.claude/skills/systematic-debug/SKILL.md
cp skills/tdd-enforcer/SKILL.md      ~/.claude/skills/tdd-enforcer/SKILL.md
cp skills/code-reviewer/SKILL.md     ~/.claude/skills/code-reviewer/SKILL.md
cp skills/fullstack-builder/SKILL.md ~/.claude/skills/fullstack-builder/SKILL.md
cp skills/defect-hunter/SKILL.md     ~/.claude/skills/defect-hunter/SKILL.md
cp skills/pre-build-architect/SKILL.md ~/.claude/skills/pre-build-architect/SKILL.md
```

### Step 5 — Install Agents

```bash
cp agents/navigator.md  ~/.claude/agents/navigator.md
cp agents/builder.md    ~/.claude/agents/builder.md
cp agents/debugger.md   ~/.claude/agents/debugger.md
cp agents/reviewer.md   ~/.claude/agents/reviewer.md
cp agents/architect.md  ~/.claude/agents/architect.md
cp agents/qa-agent.md   ~/.claude/agents/qa-agent.md
```

### Step 6 — Install Commands

```bash
cp commands/plan.md          ~/.claude/commands/plan.md
cp commands/spec.md          ~/.claude/commands/spec.md
cp commands/chunk.md         ~/.claude/commands/chunk.md
cp commands/verify.md        ~/.claude/commands/verify.md
cp commands/update.md        ~/.claude/commands/update.md
cp commands/debug.md         ~/.claude/commands/debug.md
cp commands/ai-review.md     ~/.claude/commands/ai-review.md
cp commands/brainstorm.md    ~/.claude/commands/brainstorm.md
cp commands/retrospective.md ~/.claude/commands/retrospective.md
cp commands/goal.md          ~/.claude/commands/goal.md
```

### Step 7 — Install Hooks

```bash
cp hooks/pre-tool-use.sh  ~/.claude/hooks/pre-tool-use.sh
cp hooks/post-tool-use.sh ~/.claude/hooks/post-tool-use.sh
cp hooks/session-end.sh   ~/.claude/hooks/session-end.sh
chmod +x ~/.claude/hooks/*.sh
```

### Step 8 — Register Hooks in settings.json ⚠️ CRITICAL STEP

Claude Code hooks MUST be registered in `~/.claude/settings.json` to activate.
Without this step, the hook files exist but do nothing.

Create or update `~/.claude/settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "bash ~/.claude/hooks/pre-tool-use.sh"
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "bash ~/.claude/hooks/post-tool-use.sh"
          }
        ]
      }
    ],
    "Stop": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "bash ~/.claude/hooks/session-end.sh"
          }
        ]
      }
    ]
  }
}
```

**Note:** If `~/.claude/settings.json` already exists, merge the "hooks" key
into the existing JSON — do not overwrite any other settings.

### Step 9 — Install Per-Project Files

Run from your project root for EACH project:

```bash
cp /path/to/scwa-framework/project-template/CLAUDE.md    ./CLAUDE.md
cp /path/to/scwa-framework/project-template/TASKS.md     ./TASKS.md
cp /path/to/scwa-framework/project-template/DECISIONS.md ./DECISIONS.md
cp /path/to/scwa-framework/project-template/.claudeignore ./.claudeignore
```

Then edit `CLAUDE.md` — fill in project name, stack, architecture overview.

### Step 10 — Verify Installation

```bash
echo "=== CLAUDE.md ===" && ls -la ~/.claude/CLAUDE.md
echo "=== Skills ===" && ls ~/.claude/skills/
echo "=== Agents ===" && ls ~/.claude/agents/
echo "=== Commands ===" && ls ~/.claude/commands/
echo "=== Hooks ===" && ls -la ~/.claude/hooks/
echo "=== settings.json ===" && cat ~/.claude/settings.json
```

Expected skill count: 8
Expected agent count: 6
Expected command count: 10
Expected hook count: 3

---

## FIRST SESSION TEST

Open Claude Code in your project directory. Run:

```
/plan
```

Expected output: Claude reads all 3 memory files, reports current task and
next step, states constraints, confirms skills are active.

Then try:
```
/spec Add a hello world endpoint to test the framework
```

Expected: spec-architect activates, runs Phase 1 interrogation, produces
spec block, waits for approval before writing any code.

If both work: installation is complete. Framework is live.

---

## QUICK REFERENCE

```
5-Phase Protocol:  /plan → /spec → /chunk → /verify → /update

Every session:     Start with /plan. End with /update.
New feature:       /spec first. Always.
Debugging:         /debug [paste error]. Never guess before Phase 2.
Before merge:      /ai-review [paste code]. 8 layers. Blocks on security/compliance.
Large task:        /chunk first. Then spec each chunk.
Ideation:          /brainstorm [topic]
Sprint close:      /retrospective
Autonomous goal:   /goal [bounded objective]
```
