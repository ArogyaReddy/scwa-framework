# CLAUDE.md — Project Brain
# Location when installed: <your-project-root>/CLAUDE.md
# Scope: This project only. Inherits from ~/.claude/CLAUDE.md

---

## PROJECT: [PROJECT NAME]

**Purpose:** [One sentence — what this project does]
**Stack:** [e.g., Node.js + TypeScript + PostgreSQL + React]
**Owner:** Arogya Reddy
**Status:** [Active / Maintenance / Deprecated]

---

## ARCHITECTURE OVERVIEW

[2–4 sentences on how this project is structured. Entry points, key modules,
what talks to what. Update this when the architecture changes.]

**Entry points:**
- [e.g., `src/index.ts` — API server]
- [e.g., `src/workers/payroll.ts` — background job runner]

**Key directories:**
```
src/
  api/          — Route handlers (no business logic here)
  services/     — Business logic layer
  repositories/ — Database access layer
  models/       — Type definitions and domain objects
  utils/        — Pure utility functions
tests/
  unit/         — Service and repository tests
  integration/  — API endpoint tests
  e2e/          — Full flow tests
```

---

## FILES IN SCOPE (default for this project)

When spec-architect runs, these directories are always in scope unless
explicitly excluded for a given task:

- `src/services/` — Business logic
- `src/api/` — Endpoints
- `src/repositories/` — DB layer
- `tests/` — All test files

---

## FILES OUT OF SCOPE (never touch without explicit instruction)

- `database/migrations/` — Never auto-generate migrations. Always human-reviewed.
- `config/production.yml` — Production config. Never modified by Claude.
- `.env` / `.env.production` — Environment files. Never read or modified.
- `node_modules/` — Never touch.

---

## CODING STANDARDS

**Language:** TypeScript (strict mode, no `any`)
**Formatter:** Prettier (runs on save)
**Linter:** ESLint with project config
**Test framework:** Jest + Testing Library

**Naming conventions:**
- Files: `kebab-case.ts`
- Classes: `PascalCase`
- Functions/variables: `camelCase`
- Constants: `UPPER_SNAKE_CASE`
- DB columns: `snake_case`

**Money rule:** Never use JavaScript `number` for monetary values.
Use `Decimal` from the `decimal.js` library. No exceptions.

**Date rule:** All dates stored as UTC ISO 8601. Display in user locale.
Never pass raw `Date` objects across service boundaries — use ISO string.

---

## ENVIRONMENT

**Node version:** [e.g., 20.x LTS]
**Package manager:** npm (not yarn, not pnpm)
**DB:** PostgreSQL 15
**Test DB:** Separate test database — never run tests against dev DB

**Run tests:**
```bash
npm test              # Unit tests only
npm run test:int      # Integration tests
npm run test:all      # Full suite
```

**Start dev server:**
```bash
npm run dev
```

---

## PAYROLL DOMAIN CONTEXT

[Fill in project-specific payroll context here]

**Pay groups in this project:** [e.g., Hourly, Salaried, Commission]
**Pay frequency:** [e.g., Biweekly for all groups]
**States handled:** [e.g., CA, TX, NY — list all active states]
**Special rules:** [Any project-specific payroll logic not in global CLAUDE.md]

---

## KNOWN GOTCHAS

[Add project-specific traps here as you discover them]

- [e.g., "The `calculateGross` function assumes pay period is always Monday start.
  Exceptions for mid-period hires are handled in `ProrationService`, not here."]
- [e.g., "The test DB is seeded with fixtures from `tests/fixtures/`. Do not
  modify fixture files without updating all tests that depend on them."]

---

## SESSION STATE

**Current sprint goal:** [Fill in]
**Active task:** See TASKS.md
**Blocked on:** [None / describe blocker]
**Last session:** [Date and what was accomplished]

---
_Project brain. Updated every session via the session restore/save ritual._
