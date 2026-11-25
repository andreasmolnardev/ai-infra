---
name: implementation-verification
description: Verifies builds, tests, runtime behavior, and plan acceptance criteria, enforcing honest separation between written code, passed tests, satisfied requirements, and deployment.
---

# Implementation Verification

Confirm that work actually functions and satisfies the goal before claiming completion.

## Four Distinct Status Levels

Never conflate these in reports or handoffs:
1. **Code written**: Files created or edited.
2. **Tests & builds passed**: Typecheck, lint, unit/integration tests, and production build executed with observed output.
3. **Requirements satisfied**: Every requirement and acceptance criterion in the active plan is verified against real behavior (not just assumed from unit tests).
4. **Deployment completed**: Changes are built, pushed, and verified running in the target environment (`skills/deployment-verification`).

## Verification Checklist

- [ ] Run the project's typecheck, linter, and test suite; quote or summarize actual results.
- [ ] Run a build check if the project compiles or bundles.
- [ ] Exercise the actual functionality (CLI, API, UI, or integration test) for both happy paths and key edge cases.
- [ ] For service/daemon/container changes, verify against the rebuilt and restarted process—not a stale running instance.
- [ ] For UI changes, check preview/DOM if available; if preview is unavailable in the current environment, explicitly state what was *not* visually verified.
- [ ] For non-trivial or multi-client parity work, run a read-only adversarial self-review (e.g., via a subagent) comparing the original request against the actual diff and runtime behavior.
- [ ] Cross-check every item in the active plan's `## Requirements` and `## Acceptance Criteria`.
- [ ] Separate final verification output into: **Verified at runtime**, **Verified by static/unit check only**, and **Unverified (and why)**.

## Goal Completion Rule

Do not mark a goal complete because one phase, a backend-only slice, or an initial scaffold is done. Report exact phase progress against the full plan.
