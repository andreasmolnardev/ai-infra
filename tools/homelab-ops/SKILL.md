---
name: homelab-ops
description: Conventions for deploying, restarting, and verifying services on the user's homelab (Docker Compose, stacks CLI, Caddy, MCP daemons, and networked services).
---

# Homelab Ops

Load alongside `skills/deployment-verification` and `skills/full-send` when modifying or deploying homelab services.

## Core Rules

1. **Probe reality first**: Inspect the live host state (`docker ps`, `stacks` status, systemd/daemon status, Caddy config) before assuming container topology or service names.
2. **Scoped blast radius**: Only rebuild, restart, or modify the specific stack/service in scope. Never restart or prune unrelated running stacks without explicit approval.
3. **Rebuild + restart + verify**: After editing server, CLI, or MCP code, rebuild and restart the affected container/daemon (`stacks` CLI or `docker compose`), then run a live smoke/health check against the running process.
4. **Environment & PATH hygiene**: Prefer explicit binaries (`python3`, full paths if needed) and verify tool availability before chaining commands.
5. **Clean up legacy artifacts**: When retiring a service or container, remove stale compose entries, legacy aliases, or orphaned containers only after confirming they are no longer needed.
