---
name: full-stop
description: Default delivery mode—takes approved work through implementation, verification, independent review, commit, push, PR, and green CI, then stops when ready for the user to merge.
---

# Full Stop (`/full-stop`)

Default "complete this goal" delivery mode. Coordinates delivery without duplicating stages already completed in the current run.

## Guardrails

- Requires approved scope/plan (`implementation_approved: true` for substantial work; fast path for trivial tasks).
- **Never merges or deploys** in `full-stop` mode.

## Procedure

1. **Complete remaining implementation** (skip if already implemented)
   - Finish all planned vertical slices and update affected project docs (`GLOSSARY.md`, `ARCHITECTURE.md`, `DESIGN.md`, plan `Progress`).
2. **Clean up & verify** (`skills/local-cleanup`, `skills/implementation-verification`)
   - Run `local-cleanup` (`git status` / `git diff` self-audit).
   - Run verification and independent reviews if not already completed on the current diff.
3. **Commit, push & open PR**
   - Commit cleanly on a feature branch, push, and open (or update) the PR with summary and 4-level verification notes.
4. **Babysit until green**
   - Watch CI checks and review feedback; fix failing checks or small review comments.
5. **Stop & hand off** (`skills/implementation-handoff`)
   - Stop once the PR is green and merge-ready, and end with **Next Steps**.
