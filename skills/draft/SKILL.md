---
name: draft
description: Primary entry point for planning, discussing, and specifying substantial engineering work. Adaptively composes grilling, domain-modeling, design exploration, optional wayfinder discovery, and plan-management into an approved Git-based specification.
---

# Draft (`/draft`)

First-party planning and specification orchestrator. Replaces standalone grilling with an adaptive drafting process that produces a complete, actionable Git-based specification in `plans/active/`.

## Composed Capabilities (Load Progressively)

- **Decision discovery**: `external/matt-pocock/grilling`
- **Terminology & ADRs**: `external/matt-pocock/domain-modeling`
- **UI exploration & foundations**: `skills/design-bootstrapping`, `skills/brand-guidelines`, `tools/openpencil`
- **Large-scale multi-session discovery** *(optional)*: `external/matt-pocock/wayfinder`
- **Canonical specification**: `skills/plan-management`

## Adaptive Drafting

Scale effort to task complexity—never ask questions just to satisfy a ceremony:

| Task | Drafting Behavior |
| --- | --- |
| Trivial, unambiguous change | Skip formal drafting (fast path) |
| General idea or brainstorming | Lightweight discussion and questioning |
| Normal feature | Drafting with domain modeling (`GLOSSARY.md` / ADRs) |
| Major architectural change | Detailed drafting, ADRs, and optional technical prototypes |
| Large, ambiguous project | Multi-session decision discovery using `wayfinder` |
| Resuming an approved plan | Skip already resolved decisions |
| Material change to an approved plan | Reopen affected decisions only |

## Procedure

1. **Investigate facts independently**
   - Inspect the repository, runtime state, and relevant project knowledge (`AGENTS.md`, `GLOSSARY.md`, `ARCHITECTURE.md`, `DESIGN.md`, `docs/adr/`).
   - Never ask the user to establish facts you can determine from code, docs, or tools.
2. **Challenge requirements & terminology**
   - Always challenge ambiguous, overloaded, or conflicting domain terms; record confirmed terminology in `GLOSSARY.md` as it emerges.
   - Surface hidden assumptions, architectural trade-offs, and concrete edge-case scenarios.
3. **Resolve decisions in rounds**
   - Group independent unresolved decisions together and provide a **recommended answer** for every decision.
   - Record significant architectural trade-offs as ADRs under `docs/adr/` when justified.
4. **Explore UI or prototypes before final approval**
   - For substantial UI changes, run `skills/design-bootstrapping` (`tools/openpencil`) and `skills/brand-guidelines` during drafting so design decisions inform APIs, data models, and acceptance criteria.
   - Prototypes and mockups are exploratory artifacts—creating them does not authorize production implementation.
5. **Produce the canonical specification** (`skills/plan-management`)
   - Write or update the Git-based plan in `plans/active/` with Problem Statement, Goal, Requirements, Non-Goals, User Stories, Implementation/Design/Testing Decisions, Vertical Implementation Slices, and Acceptance Criteria.
   - Set `draft_completed: true` and `implementation_approved: false` until the user explicitly approves implementation.
