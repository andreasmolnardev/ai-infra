---
name: grill-me
description: Interviews the user to challenge assumptions, clarify ambiguous requirements, and resolve missing decisions before finalizing a new implementation plan.
---

# Grill Me (Local Bootstrap)

> **Note**: This is a local bootstrap version of the Grill Me workflow so `plan-management` works immediately. Replace or sync with Matt Pocock's upstream version-pinned `grill-me` skill when syncing `external/skills.lock.json`.

## When to Use
- **Mandatory** whenever creating a **new** implementation plan in `plans/active/`.
- **Skip** when resuming an already-reviewed plan (`grill_me_completed: true`).

## Procedure
1. Read the user's request, relevant codebase files, and any draft plan.
2. Identify every hidden assumption, unstated constraint, edge case, and architectural or UX fork.
3. Ask focused, high-leverage questions—one batch at a time—with a clear recommended default for each where possible.
4. Continue until all material decisions are resolved and the user agrees with the scope.
5. Record the resolved decisions in the plan's `## Decisions` section and mark `grill_me_completed: true`.
6. Stop and wait for explicit approval before starting implementation.
