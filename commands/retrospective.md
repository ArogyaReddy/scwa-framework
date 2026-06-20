---
name: retrospective
description: Learning loop command. Invoked with /retrospective.
  Reviews the last sprint or session: what worked, what failed,
  what to carry forward. Feeds DECISIONS.md with process improvements.
  Identified as the missing loop in BMAD brainstorm insights.
---

# /retrospective Command

The learning loop. The only way the framework gets smarter over time.

## Usage

```
/retrospective [optional: focus area — e.g., "debugging", "spec quality", "test coverage"]
```

## Protocol

**1. What shipped?**
Review TASKS.md COMPLETED section — what was delivered?

**2. What broke?**
Review DECISIONS.md DEFECT LEARNINGS — what went wrong?

**3. What slowed us down?**
Identify friction points: slow spec sessions, missed edge cases, re-work,
unclear requirements, test gaps, scope creep.

**4. What worked well?**
What skills, commands, patterns, or approaches reduced friction?

**5. Process decisions**
For each friction point: what one change would prevent recurrence?
Log as DECISIONS.md entry under a new "PROCESS DECISIONS" section.

## Output

```
## Retrospective — [Date]

### Shipped
- [task]: [one-line outcome]

### Broke / Regressed
- [issue]: [root cause in one sentence]

### Friction Points
- [what slowed us down]

### What Worked
- [what accelerated us]

### Process Changes (logged to DECISIONS.md)
- [specific change]: [why it prevents the identified friction]
```

## Cadence
Run /retrospective at the end of every sprint or every 2 weeks minimum.
This is the mechanism that turns experience into framework improvement.
