---
name: full-send
description: Autonomous end-to-end delivery: proves, reviews, files, and babysits the PR, merges it when green, deploys it to the homelab, and verifies the live running version.
---

# Full Send

Autonomous end-to-end delivery mode. Runs everything in `skills/full-stop`, then merges and deploys to the homelab.

## Guardrails

- **Only run when explicitly requested** ("full send").
- Do not bypass failing tests, broken builds, unresolved review blockers, or dirty unrelated changes. If blocked, stop and report the exact blocker.

## Procedure

1. **Complete `full-stop` through green PR** (`skills/full-stop`)
   - Implement, `git diff` self-audit, prove at runtime, adversarial self-review (for non-trivial changes), open PR, and babysit CI until all required checks pass and no blockers remain.
2. **Merge**
   - Merge the PR using the repository's standard merge strategy.
   - Update local default branch if needed.
3. **Deploy to homelab**
   - Build/push the updated image or artifact and rebuild/restart the affected homelab service/container/daemon (e.g., via `stacks` CLI or `docker compose`).
4. **Verify live deployment** (`skills/deployment-verification`)
   - Confirm the running container/daemon digest or version matches the merged commit.
   - Hit a live health/smoke endpoint or tool call *after* restart and check startup logs.
5. **Hand off** (`skills/implementation-handoff`)
   - Report the merged PR, deployed commit/digest, live health check result, and archive the completed plan in `plans/archive/`.
