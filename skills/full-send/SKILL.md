---
name: full-send
description: Explicit autonomous delivery mode—completes Full Stop through a green PR, merges it, deploys to the homelab, verifies the live running version, and archives the plan.
---

# Full Send (`/full-send`)

Explicit autonomous end-to-end delivery mode. Builds directly on `skills/full-stop` without re-running already-verified stages on an unchanged diff.

## Guardrails

- **Only run when explicitly requested** (`/full-send` / "full send"). Plan approval alone does not authorize merge or deployment.
- Do not bypass failing tests, broken builds, unresolved review blockers, or unrelated dirty changes. If blocked, stop and report the exact blocker.

## Procedure

1. **Reach green PR via `full-stop`** (`skills/full-stop`)
   - Ensure implementation, `local-cleanup`, verification, independent review, PR creation, and required CI checks are all green.
2. **Merge**
   - Merge the PR using the repository's standard merge strategy and sync local default branch if needed.
3. **Deploy to homelab** (`tools/homelab-ops`)
   - Build/push updated artifacts and rebuild/restart only the affected homelab service/container/daemon (`stacks` CLI or `docker compose`).
4. **Verify live deployment** (`skills/deployment-verification`)
   - Confirm the running container/daemon digest or version matches the merged commit, run a post-restart live smoke/health check, and inspect startup logs.
5. **Hand off & archive** (`skills/implementation-handoff`)
   - Report merged PR, deployed commit/digest, live health check result, archive the completed plan in `plans/archive/`, and end with **Next Steps**.
