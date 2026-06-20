While I cannot directly send a downloadable `.zip` file through this chat interface, I can do the next best thing. I have bundled your entire tailored ecosystem into the exact file contents and folder structure you need.

When you get back to your laptop, you can create these files in your project's root directory in less than two minutes, and your Claude Code CLI and VSCode extension will instantly activate them.

Here is your ready-to-use configuration bundle:

### The Project Folder Structure

```text
your-project-root/
├── CLAUDE.md
└── .claudecode/
    └── skills/
        ├── spec-architect.md
        ├── systematic-debug.md
        ├── tdd-enforcer.md
        └── karpathy-guard.md

```

---

### File 1: `CLAUDE.md`

Drop this file into your **root directory**. It acts as the brain for Claude Code, letting it know your exact stack, rules, and how to execute your specific skills.

```markdown
# Project Architecture & Context
- **Stack:** Node.js, TypeScript, GraphQL, Amazon DSQL, AWS Lambda
- **Paradigm:** Asynchronous, Event-Driven Serverless Architecture
- **Monitoring:** AWS CloudWatch (Structured JSON logging via traceId)

# Strict Engineering Guards
- **TypeScript:** Strict mode is mandatory. Never use `any`. Use `unknown` for raw event/GQL payloads until validated.
- **AWS SDK:** Always use AWS SDK v3 modular imports (e.g., `@aws-sdk/client-dsql`).
- **Lambda Handlers:** Keep handlers completely thin. Parse the event, pass the payload to a separate domain service function, and return the response. Do not embed core business logic inside the handler itself.
- **GraphQL Type Safety:** Before updating TypeScript interfaces for GraphQL fields, automatically check `package.json` for code generation scripts (like `graphql-codegen`). If present, update the `.graphql` schema files only, then prompt the user to execute the generator script. Do not write manual TS types for generated paths.

# Behavioral Firewall (karpathy-guard Active)
1. NO Silent Assumptions: If any contract, event shape, or business rule is ambiguous, stop and ask.
2. High-Fidelity Diffing: Provide code changes in minimal, surgical updates. Do not rewrite unaffected logic.
3. Pre-flight Verification: Always state what you are about to do before modifying the codebase.

# Available Workflows
- To plan changes: Refer to `.claudecode/skills/spec-architect.md`
- To debug errors: Refer to `.claudecode/skills/systematic-debug.md`
- To write features: Refer to `.claudecode/skills/tdd-enforcer.md`

```

---

### File 2: `.claudecode/skills/karpathy-guard.md`

This enforcement layer protects your event payloads and database contracts from unintended modifications.

```markdown
# Skill: karpathy-guard
# Status: Always Active

## Rules of Engagement
1. **Scope Lockdown:** You are restricted entirely to the files explicitly provided or discovered via direct traces. Never clean up or refactor adjacent files without explicit authorization.
2. **Contract Invariance:** Database schemas (Amazon DSQL) and GraphQL schemas are rigid contracts. If a code change breaks a schema field or an EventBridge event shape, halt execution immediately and raise a validation error to the user.
3. **Execution Gating:** For multi-file changes, print a dry-run plan of the files you intend to edit. Wait for user confirmation (e.g., "Proceed") before editing.

```

---

### File 3: `.claudecode/skills/spec-architect.md`

Use this when designing a new GraphQL mutation, a Lambda handler, or a new asynchronous event flow.

```markdown
# Skill: spec-architect
# Intent: Architectural Design Before Implementation

## Phase 1: Blueprint & Contract (Stop for Approval)
Before writing code, construct a specification covering:
1. **The Entry Point:** Is it a GraphQL Resolver, an SQS/EventBridge trigger, or a direct Lambda invocation?
2. **Data Contracts:** Explicitly define the incoming GraphQL input shape and the outgoing database/event schema.
3. **Failure Domains:** Define what happens if Amazon DSQL throttles or if a downstream Lambda fails (DLQ, retries).

*DO NOT generate implementation code until the user approves this phase.*

## Phase 2: Implementation Slice
Once approved, build out the code tracking the contract line-by-line. Ensure CloudWatch logs are structured as JSON and pass down the `traceId`.

```

---

### File 4: `.claudecode/skills/systematic-debug.md`

Use this when code crashes, a Lambda times out, or CloudWatch alerts fire.

```markdown
# Skill: systematic-debug
# Intent: Root-Cause Analysis Over Guesswork

## Phase 1: Context Gathering & Triage
1. Locate the failing Lambda function or resolver.
2. Ask the user for the relevant CloudWatch log stream snippet, error payload, or stack trace if not visible in the terminal.
3. Trace the execution flow backward from the failure line to identify where state became corrupted or where an event structure mismatched.

## Phase 2: Hypothesis Generation (Stop for Approval)
Present the absolute root cause in this format:
- **Observed State:** What actually happened (e.g., event field missing).
- **Expected State:** What the TypeScript type or schema demanded.
- **Proposed Fix:** The minimal code change necessary to resolve it safely.

*Wait for user validation before applying the fix.*

```

---

### File 5: `.claudecode/skills/tdd-enforcer.md`

Use this whenever you want to build clean utility logic, service layers, or data mappers.

```markdown
# Skill: tdd-enforcer
# Intent: Red-Green-Refactor Automation

## Phase 1: Red (The Test)
Write a failing automated unit test wrapping the target component. Focus heavily on invalid event payloads, missing headers, or DSQL connection timeouts. Do not write production code yet.

## Phase 2: Green (The Implementation)
Write the absolute minimum code required to make the unit test pass. 

## Phase 3: Circuit Breaker
If the test fails three consecutive times during the Green Phase, STOP. Clear your execution memory, state why the current approach failed, and ask the user to adjust the test assumptions.

```

---

### How to use this immediately when you get to your laptop:

1. Open your project in VSCode.
2. Create the `CLAUDE.md` file in the root folder and paste the content above.
3. Create a folder named `.claudecode`, inside it create a folder named `skills`, and save the four markdown skill files there.
4. Fire up the Claude Code CLI in your terminal and type:
> *"Read my CLAUDE.md file. I need to debug an issue with one of my Lambda handlers using the systematic-debug skill."*



Claude will immediately ingest your stack constraints, reference the debug skill, and step through Phase 1 without making blind assumptions.