---
name: implementation-handoff
description: Produces structured milestone and end-of-work handoff summaries covering completed work, 4-level verification status, remaining tasks, PR state, deployment steps, and plan archiving rules.
---

# Implementation Handoff

Use at meaningful milestones, phase boundaries, or before handing work back to the user for review, merge, or deployment.

## Handoff Structure

1. **Completed Work**: What was implemented (slices/features), with links to key files and updated docs.
2. **Verification Status**: Explicitly separate *Code written*, *Tests/builds passed*, *Requirements verified* (including independent reviews), and *Deployment completed*—plus anything unverified and why.
3. **Remaining Tasks**: Unfinished slices, follow-ups, or known edge cases (or "None").
4. **Git & PR Status**: Current branch, commit state, PR URL(s), CI/review status, and clean working tree confirmation.
5. **Next Steps**: Concrete follow-up actions (merge, release, deploy, migrations, or next slice).

## Plan Completion & Archiving Rules

- Run `skills/local-cleanup` (`git status` / `git diff` self-audit) before handing off.
- Update `## Progress` and `## Delivery` in the active plan.
- **When to archive** (move from `plans/active/` to `plans/archive/`):
  - Only when **all** acceptance criteria are verified **and** the work is delivered (merged, or merged + deployed for `/full-send`).
  - Do **not** archive while a PR is still open/unmerged (e.g., at the end of `/full-stop`).
