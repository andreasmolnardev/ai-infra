---
name: development-retrospective
description: Analyzes repeated agent mistakes and workflow friction, separating project knowledge updates (GLOSSARY.md, ARCHITECTURE.md, ADRs) from proposed agent skill/AGENTS.md improvements without auto-rewriting global instructions.
---

# Development Retrospective (`/development-retrospective`)

Turn recurring friction into targeted, durable improvements while keeping project knowledge and agent workflow rules cleanly separated.

## Safety Rule

**Never silently rewrite global `AGENTS.md` or workflow skills without explicit user approval.**

## Separate Project Knowledge vs. Agent Behavior

Route each lesson to the right place:
- **Domain terminology** → Project `GLOSSARY.md`
- **System behavior / topology** → Project `ARCHITECTURE.md`
- **Why a significant architectural choice was made** → Project `docs/adr/`
- **Project-specific commands or quirks** → Project-local `AGENTS.md`
- **Repeated cross-project agent mistakes** → Propose a minimal edit to the relevant `ai-infra` skill or global `AGENTS.md`

## Mid-Session Trigger (`correction-to-rule`)

Whenever the user corrects an architectural assumption, terminology error, or workflow preference during a session, propose a concise 1-line addition to the appropriate target above at the end of the turn—asking before modifying `AGENTS.md` or skills.

## Procedure

1. **Collect evidence**: Review recent failures, user corrections, wasted turns, or missed requirements; distinguish one-off slips from repeated patterns.
2. **Identify root cause**: Missing project knowledge? Missing skill trigger? Ambiguous rule? Missing verification check?
3. **Propose minimal edits**: Present each proposed change with **Pattern observed**, **Target file**, and **Proposed diff/rule**.
4. **Apply only approved changes**: Once approved, apply the edits cleanly and commit them.
