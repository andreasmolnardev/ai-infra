---
name: onboard-project
description: Integrates an existing or new repository into ai-infra by establishing mandatory project knowledge docs (AGENTS.md, GLOSSARY.md, ARCHITECTURE.md, DESIGN.md, docs/adr/) and plans/ structure from verified facts.
---

# Onboard Project (`/onboard-project`)

Establishes the mandatory project knowledge infrastructure for a repository without disrupting existing code.

## Mandatory Project Structure

```text
project/
├── AGENTS.md           # Always required — agent instructions & doc pointers
├── GLOSSARY.md         # Always required — canonical domain terminology
├── ARCHITECTURE.md     # Always required — how the system currently works
├── DESIGN.md           # Required for UI projects — visual identity & design system
├── docs/
│   └── adr/            # Significant architectural decisions (when applicable)
└── plans/
    ├── active/         # Current canonical specifications
    └── archive/        # Completed/retired plans
```

## Procedure

1. **Read-only discovery pass**
   - Inspect the actual codebase, default branch, package manager, build/test/lint commands, deployment target, `tools/` stack matches, and any existing docs (`AGENTS.md`, `CLAUDE.md`, `DESIGN.md`, CI).
   - **Facts only**: Reconstruct `GLOSSARY.md` and `ARCHITECTURE.md` from verified implementation facts. Mark unknown historical motivations as unknown rather than inventing them.
2. **Scaffold knowledge & planning files**
   - Create `plans/active/` and `plans/archive/` (with `.gitkeep` if empty) and `docs/adr/` when ADRs apply.
   - Create or update `GLOSSARY.md` (canonical domain terms, no implementation details) and `ARCHITECTURE.md` (concise system structure, modules, data flows, boundaries, persistence, deployment).
   - For UI projects, create or link `DESIGN.md` (`skills/brand-guidelines`).
   - Create or update project-local `AGENTS.md` referencing these docs, specifying when to load them progressively, and listing exact build/test/lint/dev commands, `tools/` skills, and deployment/health-check notes.
3. **Add project-local skills (only if needed)**
   - Create local skills only for repo-specific workflows that do not belong in global `ai-infra`.
4. **Verify & hand off**
   - Run `skills/local-cleanup` (`git status` / `git diff`) to confirm only onboarding files were touched, and report any open questions or unknowns.
