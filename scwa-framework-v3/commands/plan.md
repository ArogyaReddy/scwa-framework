---
name: plan
description: Session planning command. Invoked with /plan. Reads CLAUDE.md, TASKS.md,
  and DECISIONS.md to restore full context and produce a clear session execution plan.
  Use at the start of any session or when switching tasks mid-session. Part of the
  original 5-phase protocol: /plan → /spec → /chunk → /verify → /update.
---

# /plan Command

Session restore and planning. The first thing you run in every session.

## What It Does

1. Reads `~/.claude/CLAUDE.md` — restores identity, constraints, active skills
2. Reads `<project>/CLAUDE.md` — restores project context, stack, gotchas
3. Reads `TASKS.md` — identifies current task, next step, blockers
4. Reads `DECISIONS.md` — loads last 3 decisions to prevent re-litigation
5. Produces a session plan: what we're doing, in what order, what's off-limits

## Output Format

```
## Session Plan — [Date]

**Restored context:**
- Project: [name]
- Stack: [stack]
- Active constraints: [Sonnet-only, Decimal.js, etc.]

**Current task:** TASK-[XXX] — [title]
**Last decision:** [most recent DECISIONS.md entry]
**Next step:** [exact action for this session]

**Session scope:**
- Will touch: [files]
- Will NOT touch: [files]
- Skills active: [relevant skills for this session's work]

Ready. Type the first action or /spec to begin a new feature.
```

## 5-Phase Protocol Position

```
/plan → /spec → /chunk → /verify → /update
  ↑
Start here every session
```
