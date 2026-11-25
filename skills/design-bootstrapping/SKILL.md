---
name: design-bootstrapping
description: Brainstorms and bootstraps comprehensive, editable UI mockups for larger projects using OpenPencil MCP (or Slopstack Design), iterates on feedback, and records approved decisions in the Git plan.
---

# Design Bootstrapping

Use when implementing larger projects, new apps, or major multi-screen features that need end-to-end UI brainstorming and mockups before coding.

## Source of Truth

- **Application repository**: Source of truth for implementation code and brand/design tokens (`skills/brand-guidelines`).
- **OpenPencil MCP** (`tools/openpencil`, primary brainstorming tool): Declarative, editable `.op`/`.pen` mockups, layout verification, and visual iteration.
- **Slopstack Design** (optional alternative): Use when collaborating in a Slopstack Design workspace or when explicitly requested.

## Procedure

1. **Gather context**
   - Read the active implementation plan (`plans/active/...`) and project brand guidelines (`skills/brand-guidelines`).
   - Map out all required screens, navigation flows, and key states (default, empty, loading, error).
2. **Brainstorm & create editable mockups**
   - Use **OpenPencil MCP** (`tools/openpencil`) to build declarative, editable layout mockups in small atomic batches.
   - Present 2–3 distinct layout/UX directions for major architectural or navigation forks.
   - Verify geometry (`snapshot_layout`/lint) and inspect rendered screenshots before presenting.
3. **Review & iterate**
   - Ask focused questions to resolve hierarchy, layout, and interaction trade-offs.
   - Apply requested revisions and run `skills/design-unslop` until the user explicitly approves the mockups.
4. **Sync back to the Git plan**
   - Record approved design decisions, mockup references, and component/token notes under `## Decisions` in the active plan.
   - Proceed to implementation against the approved mockups.
