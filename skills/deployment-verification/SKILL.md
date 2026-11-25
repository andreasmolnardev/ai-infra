---
name: deployment-verification
description: Verifies Docker images, container registry tags, live deployments, and running service versions to confirm that intended changes are actually live.
---

# Deployment Verification

Confirm that built artifacts match the expected Git commit and are healthy in the target environment.

## Verification Steps

1. **Source commit**: Identify the expected Git SHA / release tag.
2. **Image & registry**: Verify the Docker image was built from that commit and pushed with the expected tag/digest (avoid relying on `:latest` without checking the digest).
3. **Rebuild, restart & rollout**: Rebuild/restart the affected service (`stacks` CLI, `docker compose`, or orchestrator) and confirm the new revision rolled out with no stale or crashing containers serving traffic.
4. **Running version & live smoke check**:
   - Check health endpoints, version endpoints, or container image digests on the running service.
   - Run a live smoke test / tool call *after* the restart and inspect startup logs for errors or failed migrations.
5. **Report**
   - State the expected SHA, deployed image digest/tag, health check result, and any discrepancies.
