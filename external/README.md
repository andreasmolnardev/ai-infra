# External Third-Party Skills

Third-party skills are organized by source and **version-pinned** in `external/skills.lock.json` so agents only load relevant, reproducible instructions.

## Pinning Strategy

- **Vendored snapshots + lockfile** (recommended default): Copy or sync pinned commits/tags into `external/<source>/<skill>/` and record the exact `repo`, `ref` (commit SHA or tag), and `synced_at` in `external/skills.lock.json`.
- **Why vendoring over raw submodules**: Works cleanly across worktrees, offline environments, and multiple coding-agent harnesses without requiring `git submodule update --init --recursive`.

## Sources

| Directory | Source | Intended Skills |
| --- | --- | --- |
| `external/matt-pocock/` | Matt Pocock | `grill-me`, TDD, debugging, specification verification |
| `external/expo/` | Expo | Expo & React Native development, native APIs, EAS |
| `external/vercel/` | Vercel | React & React Native best practices, performance, UI quality |
| `external/other/` | Superpowers, Trail of Bits | Systematic debugging, verification, workflows, security reviews |
