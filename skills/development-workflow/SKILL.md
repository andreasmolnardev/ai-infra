---
name: development-workflow
description: Orchestrates the 9-stage software development lifecycle (Discovery, Draft, Design & Prototyping, Specification & Approval, Implementation Slicing, Implementation, Verification & Review, Delivery, Handoff & Learning) with a lightweight fast path for small tasks.
---

# Development Workflow

Top-level orchestrator for substantial engineering work. Delegates specialized stages to dedicated first-party and external skills without duplicating their rules.

## Fast Path (Trivial, Unambiguous Tasks)

Skip formal drafting, design, and slicing when **all** of the following hold:
- Scope is small and unambiguous (e.g., a bug fix, copy tweak, or 1–2 file change).
- No architectural, terminology, or UI layout decisions are needed.

Even on the fast path, verify runtime behavior honestly and end with **Next Steps**.

## 9-Stage Lifecycle

1. **Discovery & Routing**
   - Inspect the repository, live runtime state (`git status`, running containers/services, target clients), and load project-local `AGENTS.md` + relevant `tools/` skills.
   - Classify task complexity (fast path vs. adaptive drafting vs. multi-session `wayfinder`).
2. **Draft** (`skills/draft` → `grilling`, `domain-modeling`)
   - Resolve requirements, domain terminology (`GLOSSARY.md`), and architectural trade-offs (`docs/adr/`) one decision at a time—preferring the host's structured `ask` tool (e.g., T3 Code `ask_question`) when available.
   - Skip already resolved decisions when resuming an approved plan.
3. **Design & Prototyping** (`skills/brand-guidelines`, `skills/design-bootstrapping`, `tools/openpencil`, `skills/design-unslop`)
   - Run *before* final plan approval for substantial UI or technical-risk changes so design decisions inform APIs, data models, and acceptance criteria.
   - Prototypes/mockups are exploratory and do not authorize production implementation.
4. **Specification & Approval** (`skills/plan-management`)
   - Finalize the Git-based plan in `plans/active/` with testing decisions and acceptance criteria.
   - Stop for explicit implementation approval (`implementation_approved: true`) before coding.
5. **Implementation Slicing** (`skills/plan-management`, `external/matt-pocock/to-tickets` principles)
   - Decompose approved multi-session work into independently verifiable **vertical (tracer-bullet) slices** with explicit dependencies and ownership boundaries.
6. **Implementation** (`external/matt-pocock/tdd`, `tools/` skills, parallel agents)
   - Before writing implementation code on an approved plan from `/draft` (e.g., via `/implement`, `/full-stop`, or `/full-send`), commit the plan file first if it has uncommitted changes.
   - Execute unblocked slices in parallel where ownership or worktree isolation permits; prefer the host's structured `ask` tool (e.g., T3 Code `ask_question`) when asking the user questions.
   - Test observable behavior continuously; update `Progress` and affected project docs as you go.
7. **Verification & Review** (`skills/implementation-verification`, `external/matt-pocock/code-review`)
   - Run builds, tests, runtime checks, documentation consistency checks, and independent Standards + Specification (+ Design for UI) reviews.
8. **Delivery** (`skills/local-cleanup`, `skills/full-stop` or `skills/full-send`)
   - Run `local-cleanup`, then deliver via `/full-stop` (default: merge-ready green PR) or `/full-send` (explicit: merge, homelab deploy, live `deployment-verification`).
9. **Handoff & Learning** (`skills/implementation-handoff`, `skills/development-retrospective`)
   - Report status across the 4 verification levels, archive completed plans in `plans/archive/`, propose workflow improvements if recurring friction occurred, and end with **Next Steps**.
