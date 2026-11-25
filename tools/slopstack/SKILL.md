---
name: slopstack-development
description: Applies shared Slopstack architecture, conventions, and multi-app patterns when working in Slopstack repositories.
---

# Slopstack Development

Shared conventions for Slopstack projects. Always defer to project-local `AGENTS.md` when a repository overrides these defaults.

## Core Conventions

- **Plan-driven**: Keep feature plans in `plans/active/` and sync approved Slopstack Design decisions back into the plan.
- **Clear boundaries**: Keep UI components, domain logic, and persistence/API adapters cleanly separated.
- **Type safety end-to-end**: Share schemas/types between frontend and backend where supported; avoid untyped `any` boundaries.
- **Self-hosted & portable**: Prefer straightforward configuration (env vars, Dockerfiles, standard health endpoints) with minimal vendor lock-in.
- **Verify real flows**: Test the running app/API end-to-end, not just isolated mocks.
