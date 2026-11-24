---
name: ui-design-workflow
description: Generates declarative, editable UI layout mockups in Slopstack Design (or Open Pencil MCP), collects user feedback and approvals, and records decisions in the Git plan.
---

# UI Design Workflow

Design before building when a feature introduces new screens, major layout changes, or non-trivial UX flows.

## Source of Truth

- **Application repository**: Source of truth for implementation code and local design system tokens.
- **Slopstack Design** (primary backend): Stores design proposals, layout mockups, revisions, and approvals.
- **Open Pencil MCP** (optional alternative): Use if Slopstack Design is unavailable or the user explicitly requests it.

## Procedure

1. **Gather context**
   - Read the active implementation plan (`plans/active/...`).
   - Inspect the project's existing design system (`skills/global-design-system`).
2. **Create editable mockups**
   - Build declarative, editable layout mockups via Slopstack Design's MCP interface (prefer structured layouts over static screenshots or preview-only URLs).
   - Cover key states (default, empty, loading, error) when relevant.
3. **Present alternatives & questions**
   - Share 2–3 focused layout/UX alternatives when meaningful trade-offs exist.
   - Ask concise, concrete questions to resolve layout, hierarchy, or interaction choices.
4. **Iterate & approve**
   - Apply requested revisions in Slopstack Design until the user explicitly approves a design.
5. **Sync back to the Git plan**
   - Record approved design decisions, mockup links/IDs, and any token/component notes under `## Decisions` in the active plan.
   - Proceed to implementation against the approved design.
