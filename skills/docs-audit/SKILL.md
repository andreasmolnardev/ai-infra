---
name: docs-audit
description: Audits repository documentation by verifying every concrete claim against the actual codebase and opens clean PR(s) to fix outdated or inaccurate docs.
---

# Docs Audit

Verifies that documentation matches reality—not assumptions—and opens PR(s) to bring outdated docs up to date.

## Procedure

1. **Discover documentation**
   - Locate `README.md`, `docs/`, `AGENTS.md`, `DESIGN.md`, and other active Markdown/doc files (skip `plans/archive/` and vendored third-party docs).
2. **Extract & verify concrete claims**
   - Check every verifiable claim against the actual codebase and config:
     - File paths, directory trees, and internal links.
     - Build, test, dev, and deploy commands / CLI flags.
     - Environment variables, ports, endpoints, and config schemas.
     - Architecture descriptions, supported features, and workflow steps.
   - Classify each finding as: **Verified**, **Outdated / Inaccurate**, **Broken link / Missing file**, or **Unverifiable** (requires live env/credentials).
3. **Handle code-vs-doc ambiguities safely**
   - If a doc contradicts the code and it is unclear whether the doc is stale or the code has a bug, do **not** guess—flag it explicitly in the report / PR description.
4. **Fix & open PR(s)**
   - Create a dedicated branch (e.g., `docs/audit-sync`), update only the confirmed outdated docs, and keep edits concise and faithful to the repo's style.
   - Run `skills/local-cleanup` (`git status` / `git diff` self-audit) to confirm no unrelated files were touched.
   - Open a PR (or separate focused PRs if changes span unrelated subsystems) summarizing every outdated claim found, the codebase evidence, and any flagged ambiguities.
