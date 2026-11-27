---
name: adopt-agent
description: Links this repository's global AGENTS.md, skills, tools, and external skills into a target coding agent's global skills/config directory, validating transitive external dependencies and supporting files.
---

# Adopt Agent (`/adopt-agent`)

Use when setting up or updating a coding agent on a machine so it discovers and loads this repository's global skills and instructions.

## Safety Rule

Never overwrite or delete existing non-symlink user files in an agent's config directory without explicit confirmation. Prefer idempotent symlinks back to this repository.

## Procedure

1. **Identify the target agent & global paths**
   - Determine which agent is being adopted (e.g., T3 Code, Codex, OpenCode, Claude Code, Antigravity) and inspect its actual global skills/instructions directory on disk before writing anything.
2. **Validate external skill dependencies**
   - Check `external/skills.lock.json` and confirm every required underlying external skill (e.g., `grilling`, `domain-modeling`, `code-review`, `tdd`, `wayfinder`) and its supporting `references/` or `scripts/` files exist on disk.
   - Flag any missing transitive dependency before linking.
3. **Link global skills & instructions**
   - Symlink each skill directory from `skills/`, `tools/`, and pinned `external/` sources into the agent's global skills directory (or configure its skill search path if supported).
   - Link or reference the root `AGENTS.md` as the agent's global instructions file where supported.
4. **Check for conflicts & clean stale links**
   - If a target path already exists as a regular file/directory (not a symlink to this repo), stop and report it rather than clobbering it.
   - Remove broken symlinks pointing to renamed/deleted skills in this repo.
5. **Verify discovery**
   - Confirm all linked skills resolve cleanly (no broken symlinks) and, if the agent has a CLI or config check, verify harness compatibility and discovery.
   - Record any harness-specific notes or helper scripts under `integrations/<agent>/`.
