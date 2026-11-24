---
name: plan-management
description: Creates, maintains, and archives Git-based implementation plans in plans/active/ and plans/archive/. Enforces mandatory grill-me review on new plans.
---

# Plan Management

Implementation plans live directly in each project's Git repository and serve as the single specification system.

## Directory Layout

```text
plans/
├── active/
│   ├── small-feature.md
│   └── major-feature/
│       ├── plan.md
│       ├── frontend.md
│       ├── backend.md
│       └── integration.md
└── archive/
```

- **Small feature**: Single Markdown file in `plans/active/<slug>.md`.
- **Major feature**: Directory `plans/active/<slug>/` with a parent `plan.md` (owns overall goal, architecture, and cross-cutting decisions) and subplans (e.g., `frontend.md`, `backend.md`, `integration.md`) referenced via relative Markdown links so agents can execute them in parallel.
- **Completed / retired**: Move from `plans/active/` to `plans/archive/`.

## Required Plan Structure

Every plan must start with a small YAML metadata header followed by these sections:

```markdown
---
title: Feature Name
status: draft | reviewed | in-progress | blocked | done
created: YYYY-MM-DD
updated: YYYY-MM-DD
grill_me_completed: false
---

# Feature Name

## TL;DR
2–4 sentences summarizing the problem, approach, and expected outcome.

## Goal
What success looks like at the end of the entire effort.

## Requirements
- Functional and non-functional requirements.

## Implementation Phases
- [ ] Phase 1: ...
- [ ] Phase 2: ...

## Acceptance Criteria
- Concrete, verifiable checks that prove the goal is met.

## Progress
- Current state, completed phases, and blockers.

## Decisions
- Key architectural, UX, and scope decisions (including approved design decisions).

## Delivery
- Branch/PR links, deployment notes, and follow-up items.
```

## Mandatory Rules

1. **Grill Me on new plans**: Every newly created plan must go through `grill-me` (`external/matt-pocock/grill-me/SKILL.md`) to challenge assumptions, clarify requirements, and resolve missing decisions before setting `status: reviewed` and `grill_me_completed: true`.
2. **Resuming reviewed plans**: When resuming an existing plan with `grill_me_completed: true`, skip `grill-me` and continue from `Progress`.
3. **Plan ≠ implementation approval**: Creating or updating a plan does not authorize starting implementation. Wait for explicit user approval unless already granted.
4. **Keep plans current**: Update `Progress`, `Decisions`, and `Delivery` as work advances so any agent can pick up cleanly.
