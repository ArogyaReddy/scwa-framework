It is completely okay that you aren't sure! When you are working in a modern, decoupled stack, or if you joined a project that was already set up, the plumbing between the different layers can sometimes feel like a black box.

Since you explicitly want to understand this concept, let's break down exactly what this means, why it matters for your AWS Lambda setup, and how you can figure out what your project is doing.

### The Core Challenge: Two Different Type Systems

Your project is using two completely different languages that both care deeply about "types" (the shape of your data):

1. **GraphQL** uses its own schema language (e.g., `type User { id: ID!, name: String! }`).
2. **TypeScript** uses its own syntax (e.g., `interface User { id: string; name: string; }`).

For your Lambda functions to process data safely, your TypeScript code needs to know exactly what the GraphQL data looks like. You have two ways to bridge this gap.

### The Two Approaches Compared

| Feature | Manual Typing | Automatic Generation |
| --- | --- | --- |
| **How it works** | You write the TypeScript `interface` or `type` by hand to match what you wrote in your `schema.graphql` file. | A tool (like `graphql-codegen`) reads your `schema.graphql` file and automatically writes the TypeScript types for you. |
| **The Danger** | **Drift.** If you add a `phoneNumber` field to GraphQL but forget to add it to your manual TypeScript file, your app will compile perfectly but crash in production. | **Setup Complexity.** It requires configuration upfront to teach the tool how to read your specific files and where to output them. |
| **Maintenance** | High. You have to update two files every time a data requirement changes. | Zero. You update the GraphQL schema, run a script, and your TypeScript types update instantly. |

For an event-driven architecture with Amazon DSQL and Lambda, **Automatic Generation is highly recommended**. If your types drift, your EventBridge payloads will fail, and debugging distributed serverless events is notoriously painful.

---

### How to Check Your Project's Setup

You can find out exactly which method your project is using in about 60 seconds. Open your project in VSCode and check these three things:

**1. Check your `package.json` file**
Look under the `dependencies` or `devDependencies` sections. Search for anything with the word `codegen`.

* If you see `@graphql-codegen/cli` or similar, you are using automatic generation.
* Also, check the `scripts` section. Do you see a script like `"generate": "graphql-codegen"`?

**2. Look for a Configuration File**
Code generators need instructions. Look in the root folder of your project for a file named `codegen.yml`, `codegen.ts`, or `codegen.json`. If it exists, you are auto-generating.

**3. Look for "Do Not Edit" Warnings**
Find the file in your codebase where your TypeScript types for GraphQL are stored (often named something like `generated.ts`, `types.ts`, or `graphql.ts`). Open it and look at the very top line.

* If it has a giant comment saying `// THIS FILE IS AUTO-GENERATED, DO NOT EDIT`, you are using a generator.

### Why Claude Needs to Know This

If you are using auto-generation, you must add a rule to your `CLAUDE.md` file telling Claude *never* to edit the generated TypeScript file directly. Instead, you instruct Claude to edit the `schema.graphql` file and then run the generation script. If Claude edits an auto-generated file, your changes will be permanently erased the next time the script runs!

Did you find any `codegen` dependencies in your `package.json` or a generated warning at the top of your type files?