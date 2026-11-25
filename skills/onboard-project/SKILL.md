---
name: onboard-project
description: Integrates an existing repository into the AI development workflow by adding a project-local AGENTS.md, plans/ structure, stack references, and local conventions without disrupting existing code.
---

# Onboard Project (`ONBOARD-PROJECT`)

Use when bringing an existing repository into the centralized AI workflow.

## Procedure

1. **Read-only discovery pass**
   - Detect the actual default branch, package manager, build/test/lint commands, and deployment target (e.g., homelab stack, EAS, Docker).
   - Identify the tech stack (`stacks/` matches) and any existing design system, tokens, or component library.
   - Check for existing docs, `AGENTS.md`, `CLAUDE.md`, or CI workflows so nothing is duplicated or contradicted.
2. **Scaffold workflow structure**
   - Create `plans/active/` and `plans/archive/` (with `.gitkeep` if empty).
   - Create or update the project-local `AGENTS.md` with:
     - Project overview and architecture boundaries.
     - Exact build, test, lint, and local dev commands (and any PATH/tool quirks).
     - Which `stacks/` skills apply.
     - Local design system / brand guideline pointers (if UI-facing).
     - Deployment/verification notes (e.g., homelab service name, health endpoint).
3. **Add project-local skills (only if needed)**
   - Create local skills only for repo-specific workflows that do not belong in global `ai-infra`.
4. **Verify & hand off**
   - Run a quick `git status` / `git diff` check to confirm only onboarding files were added/updated.
   - Summarize what was configured and any open questions (e.g., missing CI or deployment target).
