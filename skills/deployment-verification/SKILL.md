---
name: deployment-verification
description: Verifies Docker images, container registry tags, live deployments, and running service versions to confirm that intended changes are actually live.
---

# Deployment Verification

Confirm that built artifacts match the expected Git commit and are healthy in the target environment.

## Verification Steps

1. **Source commit**: Identify the expected Git SHA / release tag.
2. **Image & registry**: Verify the Docker image was built from that commit and pushed with the expected tag/digest (avoid relying on `:latest` without checking the digest).
3. **Deployment state**: Check the orchestrator / host (Docker Compose, Kubernetes, Fly, Railway, etc.) to confirm the new revision rolled out and old/crashing containers are not serving traffic.
4. **Running version & health**:
   - Check health endpoints, version endpoints, or container image digests on the running service.
   - Inspect startup logs for errors or failed migrations.
5. **Report**
   - State the expected SHA, deployed image digest/tag, health check result, and any discrepancies.
