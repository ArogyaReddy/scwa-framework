# Claude Code Go-To Pack

This starter pack gives you a practical Claude Code setup for TypeScript, Playwright, full-stack development, debugging, defect fixing, test automation, and architecture work.

## Included

- `.claude/CLAUDE.md` — project operating rules
- `.claude/skills/` — 10 ready-to-use custom skill templates
- `install-user-skills.sh` — installs skills to `~/.claude/skills`
- `install-project-skills.sh` — installs skills into the current project's `.claude/skills`

## Suggested default stack

- review
- debug
- webapp-testing
- test
- api
- security
- refactor
- perf
- docs
- skill-creator

## Install to your user profile

```bash
chmod +x install-user-skills.sh
./install-user-skills.sh
```

## Install into a project

```bash
chmod +x install-project-skills.sh
./install-project-skills.sh /path/to/your-project
```

## Use

Place `.claude/CLAUDE.md` in your project root. Keep these skills in either `~/.claude/skills/` or `your-project/.claude/skills/`.

Then prompt naturally, for example:

- Review this PR for logic bugs, security risks, and missing tests.
- Debug why this Playwright test is flaky in CI.
- Generate tests for this service and cover edge cases.
- Refactor this module without changing behavior.
- Audit this auth flow for security issues.
