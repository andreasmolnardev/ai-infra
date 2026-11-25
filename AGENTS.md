# Global Agent Instructions

These rules apply across all repositories unless explicitly overridden by a project-local `AGENTS.md` or local skill. Project-local conventions always take precedence.

## Core Principles

- **Skills are progressive**: Load only the skills relevant to the current task. Keep skills small, focused, and composable.
- **Plans are specs**: Substantial work is driven by Git-based plans in `plans/active/` rather than a separate spec system.
- **Grill before finalizing**: Every newly created plan must go through `grill-me` to challenge assumptions and resolve missing decisions. Resuming an already-reviewed plan skips `grill-me`.
- **Plan ≠ approval to implement**: Creating or updating a plan does not automatically authorize implementation.
- **Avoid overhead on small tasks**: Trivial fixes and single-file changes should skip formal planning and design stages.

## Execution & Delegation

- **Parallel agents**: Support dependency-aware delegation. Multiple agents may work in a shared checkout only when each agent has explicit, non-overlapping file ownership.
- **Goal completion**: Never declare a goal finished because a single phase, scaffold, or happy-path prototype is complete. Track remaining phases and acceptance criteria explicitly.
- **Honest verification**: Always distinguish between:
  1. Code written
  2. Tests / builds passed
  3. Requirements satisfied
  4. Deployment completed
- **Handoffs**: At meaningful milestones, report completed work, remaining tasks, PR status, and deployment steps.
- **Next logical steps**: When doing coding work, always end the response with a short **Next Logical Steps** section suggesting the clearest follow-up actions.
- **Delivery modes**: Default "complete this goal" uses `full-stop` (prove, PR, green CI, stop before merge). Only merge and deploy to the homelab when explicitly asked for `full-send`.

## Safety & Hygiene

- **Dirty-tree hygiene**: Check `git status` before starting, never revert or overwrite unrelated dirty files, and run a `git diff` self-audit before committing or handing back.
- **Branch cleanup**: Audit branches against the repository's actual default branch (accounting for squash-merges and cherry-picks). Remain read-only until explicit user approval.
- **Design systems**: Respect the project's existing `DESIGN.md`, tokens, and component library first. Use `brand-guidelines` for visual identity/foundations, `design-unslop` when creating/reviewing/refining UI, and `design-bootstrapping` (with OpenPencil MCP via `tools/openpencil`) for larger mockup-driven projects.
- **Retrospectives**: When identifying repeated agent mistakes, propose improvements to skills or `AGENTS.md`—never silently rewrite them without approval.
