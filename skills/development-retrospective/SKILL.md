---
name: development-retrospective
description: Analyzes repeated agent mistakes, friction points, and workflow gaps, proposing targeted improvements to skills or AGENTS.md without auto-rewriting them.
---

# Development Retrospective

Turn recurring agent mistakes into small, concrete improvements to skills and instructions.

## Safety Rule

**Propose changes—never automatically rewrite skills or `AGENTS.md` without explicit user approval.**

## Procedure

1. **Collect evidence**
   - Review recent failures, user corrections, wasted turns, or missed requirements.
   - Distinguish one-off mistakes from repeated patterns.
2. **Identify root cause**
   - Missing trigger or ambiguous instruction in a skill?
   - Missing project-local convention in the repo's `AGENTS.md`?
   - Missing verification step or tool/script?
3. **Propose minimal edits**
   - Prefer adding a crisp 1–2 line rule or checklist item to the most specific skill (or project-local `AGENTS.md`) rather than bloating the global `AGENTS.md`.
   - Present each proposed change with: **Pattern observed**, **Target file**, and **Proposed diff/rule**.
4. **Apply only approved changes**
   - Once approved, apply the edits cleanly and commit them.
