---
name: docs-audit
description: Audits repository documentation (GLOSSARY.md, ARCHITECTURE.md, DESIGN.md, docs/adr/, AGENTS.md, README.md, plans/) against the actual codebase and opens clean PR(s) to fix outdated or inconsistent docs.
---

# Docs Audit (`/docs-audit`)

Verifies that project knowledge and documentation match reality—not assumptions—and opens focused PR(s) to bring outdated docs up to date.

## Scope to Verify

- **`GLOSSARY.md`**: Consistency between canonical domain terms and actual code/API/UI naming.
- **`ARCHITECTURE.md`**: Accuracy of module structure, data flows, boundaries, persistence, and deployment against the real codebase.
- **`docs/adr/`**: Relevance of existing ADRs and whether any decisions have been superseded without being marked.
- **`DESIGN.md`**: Alignment with the actual component library and design tokens.
- **`AGENTS.md` & `README.md`**: Valid doc pointers, file paths, links, build/test/deploy commands, CLI flags, env vars, and ports.
- **`plans/active/` & `plans/archive/`**: Consistency between active plans and actual repo state (flag completed plans not yet archived).

## Procedure

1. **Discover documentation**: Locate all active docs above (skip vendored third-party docs).
2. **Verify every concrete claim**: Check against the actual codebase and config. Classify each finding as **Verified**, **Outdated / Inaccurate**, **Broken link / Missing file**, or **Unverifiable** (needs live env/credentials).
3. **Flag ambiguities safely**: If a doc contradicts the code and it is unclear which is wrong, do **not** guess—flag it explicitly in the report / PR description.
4. **Fix & open PR(s)**:
   - On a dedicated branch (e.g., `docs/audit-sync`), update only confirmed outdated docs.
   - Run `skills/local-cleanup` (`git status` / `git diff` self-audit).
   - Open focused PR(s) listing every corrected claim, codebase evidence, and any flagged ambiguities.
