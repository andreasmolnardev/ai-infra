---
name: ux-walkthrough
description: Audits a UI via task-based cognitive walkthroughs of 4–6 end-to-end user journeys, checking dead ends, destructive-action safety, async recovery loops, microcopy, and popover/modal ergonomics.
---

# UX Walkthrough (Task-Based Cognitive Walkthrough & Microcopy Audit)

Audit a user interface by walking through concrete end-to-end user journeys rather than reviewing isolated components.

## When to Use

- Before shipping a new feature, flow, or significant UI overhaul.
- During UI review alongside `skills/design-unslop` (which focuses on visual hierarchy and removing AI slop; `ux-walkthrough` focuses on task completion, safety, recovery, and microcopy).
- When investigating user friction, confusing copy, broken flows, or missing feedback states.

## Procedure

1. **Select 4–6 end-to-end user journeys** covering the app's core lifecycle:
   - **First-run / onboarding**: Empty states, initial setup, first meaningful action.
   - **Primary creation / editing flow**: Creating, editing, validating, and saving core entities.
   - **Switching / navigation**: Moving between views, contexts, tabs, filters, or deep links.
   - **Configuration / settings**: Viewing, modifying, and persisting preferences or integrations.
   - **Destructive / approval actions**: Deleting, revoking, resetting, or confirming high-impact changes.
   - **Error / recovery paths**: Network failures, validation errors, permission denials, and retry flows.
2. **Trace each journey end-to-end** in the actual code (and rendered UI when available), following every click, form submission, route transition, state change, and failure branch.
3. **Check every journey against the 5 audit lenses** below.
4. **Report findings** grouped by journey with severity, exact `file:line` references, and concrete fixes, followed by top cross-cutting priorities.

## What to Check on Every Journey

- **Dead ends & missing CTAs**: Blank or unhelpful empty states, actions that neither navigate nor give visible feedback, unreachable or hidden controls, and flows with no clear next step.
- **Destructive-action safety**: Require explicit confirmation or reversible undo before deleting, revoking, overwriting, or triggering irreversible actions.
- **Async & recovery loops**:
  - Pending/disabled states during in-flight requests (prevent double-submits).
  - Draft/input preservation when a submission fails.
  - Explicit feedback for copy, save, and background actions.
  - Accessible error banners using `role="alert"` (or equivalent live region) with actionable recovery steps.
- **Microcopy & jargon**: Replace internal implementation terms, raw enum values, hardcoded dev defaults, and cryptic abbreviations with clear, domain-accurate product language (aligning with `GLOSSARY.md` when present).
- **Popover / modal ergonomics**:
  - Close menus and popovers when an item is selected or an action completes.
  - Support `Enter` to submit forms and `Escape` to dismiss overlays.
  - Avoid native browser dialogs (`window.prompt`, `window.confirm`, `window.alert`); use product-native modals/confirmations.

## Output Format

Group findings by user journey. For each finding, include:

- **Severity**:
  - `P0` — Blocks task completion, causes data loss, or executes an unsafe destructive action without guardrails.
  - `P1` — Significant friction, missing error recovery, confusing jargon, or broken ergonomics.
  - `P2` — Polish, minor copy improvements, or secondary convenience gaps.
- **Location**: Exact `file:line` reference(s).
- **Issue**: What happens during the journey and why it hurts the user.
- **Fix**: Concrete code or copy change.

End the report with a **Top Cross-Cutting Priorities** section listing the highest-leverage systemic fixes (e.g., shared confirmation dialog, form error banner pattern, or copy cleanup) ordered by impact.

## Rules

- Walk actual user paths; do not produce a generic component-by-component checklist.
- Ground every finding in verified code or observed runtime behavior with exact file/line references.
- Defer to project-local `GLOSSARY.md`, `DESIGN.md`, and `AGENTS.md` conventions.
