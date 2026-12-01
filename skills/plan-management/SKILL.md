---
name: plan-management
description: Creates, maintains, slices, and archives Git-based implementation plans in plans/active/ and plans/archive/. Enforces draft completion and separate implementation approval, testing decisions, and vertical tracer-bullet slicing.
---

# Plan Management

Git-based implementation plans in `plans/active/` are the canonical specifications for substantial work.

## Directory Layout (Vertical Slicing Preferred)

```text
plans/
├── active/
│   ├── small-feature.md
│   └── major-feature/
│       ├── plan.md
│       ├── 01-first-vertical-slice.md
│       ├── 02-second-vertical-slice.md
│       └── 03-third-vertical-slice.md
└── archive/
```

- **Small feature**: Single Markdown file in `plans/active/<slug>.md`.
- **Major feature**: Directory `plans/active/<slug>/` with a parent `plan.md` (overall goal, decisions, acceptance criteria) and **vertical (tracer-bullet) slices** referenced via relative Markdown links.
  - Prefer narrow, end-to-end slices that span all required layers and produce independently verifiable behavior—avoid horizontal technology-layer splits (`frontend.md` / `backend.md`) as the default.
  - Exception: wide mechanical refactors may use an expand–migrate–contract sequence.
  - Each slice defines: deliverable, acceptance criteria, dependencies, verification strategy, and file ownership boundaries so unblocked slices can run in parallel.
- **Completed / retired**: Move from `plans/active/` to `plans/archive/` only when all acceptance criteria are verified and delivery is complete.

## Required Plan Structure

```markdown
---
title: Feature Name
status: draft | reviewed | in-progress | blocked | done
created: YYYY-MM-DD
updated: YYYY-MM-DD
draft_completed: false
implementation_approved: false
---

# Feature Name

## TL;DR
## Problem Statement
## Goal
## Requirements
## Non-Goals
## User Stories
## Implementation Decisions
## Design Decisions
## Testing Decisions
## Implementation Slices
## Acceptance Criteria
## Progress
## Delivery
```

## Mandatory Rules

1. **Draft before finalizing**: Substantial new plans go through `skills/draft` (`/draft`) before setting `status: reviewed` and `draft_completed: true`.
2. **Drafting ≠ implementation approval**: Keep `implementation_approved: false` until the user explicitly authorizes implementation.
3. **Commit the approved plan first**: When starting implementation (e.g., `/implement`, `/full-stop`, or `/full-send`) on an approved plan from `/draft`, commit the plan file first if it has uncommitted changes before writing implementation code.
4. **Structured questions**: When asking the user questions during drafting or implementation, prefer the host's structured `ask` tool (e.g., T3 Code `ask_question`) when available.
5. **Reference, don't duplicate**: Link to `GLOSSARY.md`, `ARCHITECTURE.md`, `DESIGN.md`, and `docs/adr/` rather than duplicating permanent project knowledge. Avoid over-prescribing exact internal file paths unless critical to the spec.
6. **Resuming approved plans**: Skip already resolved decisions; reopen only decisions affected by material changes.
7. **Keep plans live**: Update `Progress` and `Delivery` as slices land.
