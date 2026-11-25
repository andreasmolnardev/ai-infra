---
name: development-workflow
description: Orchestrates the end-to-end software development lifecycle (Request, Grill Me, Plan Management, UI Design, Implementation, Verification, Integration, Handoff) with a lightweight fast path for small tasks.
---

# Development Workflow

Orchestrator for substantial engineering tasks. Delegates specialized stages to dedicated skills rather than duplicating their rules.

## Fast Path (Small Tasks)

Skip formal planning and UI design when **all** of the following hold:
- Scope is small and unambiguous (e.g., a bug fix, copy tweak, small refactor, or 1–2 file change).
- No architectural decisions or UI layout changes are needed.

Even on the fast path, still run relevant verification and report results honestly.

## 8-Stage Lifecycle

1. **Request & Probe Reality First**
   - Understand the task, inspect the repository, and load any project-local `AGENTS.md` and relevant `tools/` skills.
   - Run a read-only discovery pass on live state (`git status`, running containers/services, target clients) before proposing architecture or editing infra/config—never guess topology.
2. **Grill Me** (`external/matt-pocock/grill-me`)
   - Mandatory when creating a **new** plan. Challenge assumptions, clarify requirements, and surface missing decisions.
   - Skip when resuming an already-reviewed plan.
3. **Plan Management** (`skills/plan-management`)
   - Create or load the Git-based plan in `plans/active/`.
   - Stop for user approval before implementing a newly created plan.
4. **UI Design** (`skills/brand-guidelines`, `skills/design-bootstrapping`, `skills/design-unslop`)
   - Use `brand-guidelines` to follow or establish visual identity/tokens, `design-bootstrapping` for larger projects needing editable mockups, and `design-unslop` to review/refine interfaces.
   - Record approved design decisions back into the plan.
5. **Implementation**
   - Execute phases in dependency order.
   - For parallel work, delegate subplans or independent modules with explicit, non-overlapping file ownership (especially in a shared checkout) or isolated worktrees.
   - Do not declare the goal finished after a single phase or initial scaffold.
6. **Verification** (`skills/implementation-verification`)
   - Verify builds, tests, runtime behavior, and every acceptance criterion in the plan.
7. **Integration & Cleanup** (`skills/local-cleanup`, `skills/repo-cleanup`, `skills/deployment-verification`, `skills/full-stop`, `skills/full-send`)
   - Run `local-cleanup` on the task's working tree; use `repo-cleanup` for broader branch/PR/issue audits (read-only until approved).
   - Follow the requested delivery mode: `full-stop` (stop at merge-ready PR) or `full-send` (merge, deploy to homelab, and verify live).
8. **Handoff** (`skills/implementation-handoff`)
   - Summarize completed work, remaining tasks, PR status, and next deployment/merge steps.
   - Always end coding responses with a brief **Next Logical Steps** section.
   - Archive completed plans in `plans/archive/`.
