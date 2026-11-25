---
name: implementation-handoff
description: Produces structured milestone and end-of-work handoff summaries covering completed work, verification status, remaining tasks, PR state, and deployment steps.
---

# Implementation Handoff

Use at meaningful milestones, phase boundaries, or before handing work back to the user for review, merge, or deployment.

## Handoff Structure

Provide a concise, scannable report with these sections:

1. **Completed Work**
   - What was implemented, with links to key files and updated plan sections.
2. **Verification Status**
   - Explicitly separate: code written, tests/builds run (with pass/fail), requirements verified, and anything not verified.
3. **Remaining Tasks**
   - Unfinished phases, follow-ups, or known edge cases (or explicitly state "None").
4. **Git & PR Status**
   - Current branch, commit state, PR URL(s), CI/review status, and whether the branch is clean.
5. **Merge & Deployment Next Steps**
   - Concrete actions required to merge, release, or verify in production/staging (migrations, env vars, image builds, etc.).

## Plan & Git Hygiene

- Run a `git status` and `git diff` self-audit before handing off to confirm every changed line belongs to the current request and no stray or unrelated files were touched.
- Update `## Progress` and `## Delivery` in the active plan before handing off.
- If the entire goal is complete and merged/delivered, move the plan from `plans/active/` to `plans/archive/`.
