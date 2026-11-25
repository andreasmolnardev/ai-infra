---
name: design-bootstrapping
description: Brainstorms and bootstraps comprehensive, editable UI mockups for larger projects in Slopstack Design (or Open Pencil MCP), iterates on feedback, and records approved decisions in the Git plan.
---

# Design Bootstrapping

Use when implementing larger projects, new apps, or major multi-screen features that need end-to-end UI brainstorming and mockups before coding.

## Source of Truth

- **Application repository**: Source of truth for implementation code and brand/design tokens (`skills/brand-guidelines`).
- **Slopstack Design** (primary backend): Stores design proposals, declarative editable mockups, revisions, and approvals.
- **Open Pencil MCP** (optional alternative): Use if Slopstack Design is unavailable or the user requests it.

## Procedure

1. **Gather context**
   - Read the active implementation plan (`plans/active/...`) and project brand guidelines (`skills/brand-guidelines`).
   - Map out all required screens, navigation flows, and key states (default, empty, loading, error).
2. **Brainstorm & create editable mockups**
   - Build declarative, editable layout mockups for the full scope via Slopstack Design's MCP interface (prefer structured mockups over static screenshots).
   - Present 2–3 distinct layout/UX directions for major architectural or navigation forks.
3. **Review & iterate**
   - Ask focused questions to resolve hierarchy, layout, and interaction trade-offs.
   - Apply requested revisions in Slopstack Design until the user explicitly approves the mockups.
4. **Sync back to the Git plan**
   - Record approved design decisions, mockup links/IDs, and component/token notes under `## Decisions` in the active plan.
   - Proceed to implementation against the approved mockups.
