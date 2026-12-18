---
name: implementation-verification
description: Verifies builds, tests, runtime behavior, documentation consistency, and independent two-axis reviews (Standards + Specification, plus conditional Design review), enforcing honest 4-level completion reporting.
---

# Implementation Verification

Confirm that work actually functions, satisfies the specification, and meets engineering and design standards before claiming completion.

## Four Distinct Completion Levels

Never conflate these in reports or handoffs:
1. **Code written**: Files created or edited.
2. **Tests & builds passed**: Typecheck, lint, unit/integration tests, and production build executed with observed output.
3. **Requirements verified**: Every requirement and acceptance criterion in the active plan is verified against real behavior and independent review.
4. **Deployment completed**: Changes are built, pushed, and verified running in the target environment (`skills/deployment-verification`).

## Verification Checklist

- [ ] **Static & test checks**: Run typecheck, linter, test suite, and production build; summarize observed results.
- [ ] **Runtime verification**: Exercise actual functionality (CLI, API, UI, or integration test) for happy paths and key edge cases. For service/daemon/container changes, verify against the rebuilt and restarted process—not a stale instance.
- [ ] **UI / Design verification**: For any UI, layout, or styling change, capture and embed rendered screenshots of each modified view at relevant viewports as verification evidence before claiming requirements are satisfied or opening a PR; if preview is genuinely unavailable, explicitly state why and what was *not* visually verified.
- [ ] **Documentation & architecture consistency**: Whenever an implemented plan changes anything about the system architecture (new endpoints, collections, env vars, boundaries, or flows), those changes must be reflected in `ARCHITECTURE.md` (and any affected `GLOSSARY.md`, `DESIGN.md`, `docs/adr/`, and plan `Progress`) before finishing or merging.
- [ ] **Independent reviews (for substantial changes)** (`external/matt-pocock/code-review`):
  - Use fresh-context reviewer subagent(s) to evaluate two axes:
    1. **Standards review**: Compliance with `AGENTS.md`, `ARCHITECTURE.md`, ADRs, and engineering best practices.
    2. **Specification review**: Compliance with the approved plan and acceptance criteria (no missing requirements or unrequested scope drift).
    3. **Design review (conditional — substantial UI changes)**: Compliance with `DESIGN.md`, approved mockups, accessibility, and `skills/design-unslop`.
- [ ] **3-bucket summary**: Separate final verification output into **Verified at runtime**, **Verified by static/unit check only**, and **Unverified (and why)**.

## Goal Completion Rule

Do not mark a goal complete because one slice, a backend-only layer, or an initial scaffold is done. Report exact slice progress against the full plan.
