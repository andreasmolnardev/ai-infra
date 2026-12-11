---
title: Metadesign Skills
status: in-progress
created: 2026-12-11
updated: 2026-12-11
draft_completed: true
implementation_approved: true
---

# Metadesign Skills

## TL;DR

Add two composable skills to `ai-infra` — `skills/metadesign` and `skills/metadesign-proposals` — that let coding agents organically build and maintain a living, in-app design wiki (`/metadesign`) inside web applications, featuring a Design System overview, custom Component Showcases, and zero-drift Before/After UI Proposals. Wire them into `design-unslop`, `brand-guidelines`, `README.md`, and `AGENTS.md`.

## Problem Statement

Prompting coding agents to improve UI by referencing a design system or static `DESIGN.md` is not enough, and maintaining a separate design canvas creates drift between mockups and real component code. Developers need an in-app, code-backed way to inspect their live design system, browse custom components and variants, and review multiple concrete Before/After improvement proposals side by side—without shipping experimental forks to production or letting old proposals break builds.

## Goal

Provide framework-agnostic, skill-driven conventions in `ai-infra` so any web app can grow a minimal, shadcn-inspired `/metadesign` wiki directly from its real component code, and so agents can generate, iterate on, finalize, and archive isolated Before/After UI proposals.

## Requirements

1. **Two focused skills in `ai-infra`**:
   - `skills/metadesign/SKILL.md`: Bootstrap and maintain the in-app `/metadesign` wiki (minimal home/index page, Design System page, custom Component Showcase pages, and navigation registry).
   - `skills/metadesign-proposals/SKILL.md`: Create, iterate on, finalize, and archive Before/After UI improvement proposals (usable standalone or triggered from `skills/design-unslop`).
2. **In-app wiki structure (`/metadesign`)**:
   - **Home (`/metadesign`)**: Minimal, shadcn-inspired index with a clean sidebar and links to Design System, Component Showcases, and active Proposals.
   - **Design System (`/metadesign/design-system`)**: Live display of colors, shades, typefaces/typography scale, spacing/radii, and styled shadcn base primitives.
   - **Component Showcases (`/metadesign/components/<slug>`)**: Dedicated pages for custom components (beyond a simple restyle of a shadcn primitive), showing live variants/states and optional collapsible usage/code preview (matching the shadcn component page pattern).
   - **Proposals (`/metadesign/proposals/<slug>`)**: Minimal-text, 2-column Before/After layout:
     - **Left ("Before")**: Live rendered current production component + concise bullet list of issues to tackle.
     - **Right ("After")**: Tab bar switching between multiple distinct, insightful proposed variants (not arbitrary variations), each rendered live with the same fixture data as Before.
3. **Zero-drift & data-decoupling rules**:
   - Production components remain the single source of truth; showcases and "Before" views import the real component directly.
   - Data fetching/app state is decoupled from UI so deterministic fixture props can be injected; if a component depends on routing or app context, wrap it in a thin local mock/adapter inside the showcase or proposal—never add metadesign branches inside production components.
   - Proposed component code lives exclusively in an isolated `metadesign/proposals/<slug>/` folder (forked/copied only for the proposal).
   - Finalization is an iterative synthesis step: the user inspects proposals for insights and prompts the agent to update the real production component (rather than blindly swapping files).
4. **Proposal archiving**:
   - Once finalized, move the proposal folder into `.metadesign-archive/<slug>/` as a historical log.
   - Exclude `.metadesign-archive/` from TypeScript (`tsconfig.json`), linters, and production builds so archived forks never break the app as shared types or tokens evolve.
5. **Dev-only exposure by default**:
   - Guard `/metadesign` routes behind a dev/env check (e.g., `NODE_ENV === 'development'` or `ENABLE_METADESIGN=true`), returning 404 in production.
   - Lazy-load metadesign routes/proposals so proposal forks do not bloat production bundles.
6. **Integration across `ai-infra`**:
   - Update `skills/design-unslop/SKILL.md` to offer `skills/metadesign-proposals` for live Before/After exploration when a project uses Metadesign.
   - Update `skills/brand-guidelines/SKILL.md` to note Metadesign as the living in-app counterpart to `DESIGN.md`.
   - Register both new skills in `README.md` and reference Metadesign in `AGENTS.md` where design systems are discussed.
   - Keep `skills/design-bootstrapping` (OpenPencil) intact for greenfield/canvas-driven exploration.

## Non-Goals

- Building a standalone npm package, CLI generator, or static code template for Metadesign.
- Supporting native mobile (React Native / Expo) apps in this initial version (web apps only for now).
- Auto-merging or one-click "accept proposal" UI buttons that overwrite production code without an agent iteration step.
- Replacing `DESIGN.md` or `skills/design-bootstrapping` (OpenPencil).

## User Stories

- As a developer working on a web app, I can invoke `metadesign` to bootstrap a minimal `/metadesign` wiki tailored to my existing router and styling stack (e.g., Next.js or Vite + Tailwind/shadcn).
- As a developer adding a custom UI component, I can ask an agent to add a showcase page under `/metadesign/components/<slug>` using the real component and fixture props.
- As a developer reviewing a rough component (directly or via `design-unslop`), I can invoke `metadesign-proposals` to get a side-by-side Before/After page with 2–3 genuinely distinct, insightful variants living in an isolated proposals folder.
- As a developer finalizing a design, I can prompt the agent to synthesize the best ideas from the proposals into the real component and archive the proposal into `.metadesign-archive/` without breaking future builds.

## Implementation Decisions

- **Skill decomposition**: Two focused skills (`skills/metadesign` and `skills/metadesign-proposals`) rather than a single monolithic skill or three granular ones.
- **Prescriptive conventions, framework-agnostic execution**: Prescribe `/metadesign` routes (`design-system`, `components/<slug>`, `proposals/<slug>`), isolated `metadesign/proposals/<slug>/` forks, `.metadesign-archive/` for finalized proposals, and a lightweight typed registry/manifest (or file-based discovery) driving the home page and sidebar—while letting the agent adapt to the target app's router and bundler.
- **Production gating**: Dev-only by default (404 in prod, lazy-loaded).
- **Archive hygiene**: Move finalized proposals to `.metadesign-archive/` and exclude that directory from `tsconfig.json`, linter configs, and production builds.

## Design Decisions

- **Aesthetic**: Minimal, flat, understated shadcn-inspired layout (sidebar + clean index on Home; title + 1-line description + live preview canvas + optional collapsible code on Component Showcases; minimal-text 2-column Before/After with tabbed variants on Proposals).
- **Proposal quality bar**: Every After tab must explore a meaningful structural, ergonomic, or visual hypothesis that yields insight—never "different for the sake of being different."

## Testing Decisions

- Verify all new and updated skill files have valid YAML frontmatter (`name`, `description`), clear trigger guidance, and no broken cross-references to other `ai-infra` skills or paths.
- Verify `skills/adopt-agent` (or existing repo validation scripts, if any) recognizes the new skills cleanly.
- Run a `git diff` audit to confirm all edits are scoped, concise, and consistent with `ai-infra` conventions.

## Implementation Slices

1. **Slice 1 — Core `metadesign` skill**: Create `skills/metadesign/SKILL.md` defining the `/metadesign` route/folder contract, dev-only gating, registry/sidebar pattern, Home, Design System, and Component Showcase conventions, and fixture/data-decoupling rules.
2. **Slice 2 — `metadesign-proposals` skill**: Create `skills/metadesign-proposals/SKILL.md` defining the 2-column Before/After layout, isolated `metadesign/proposals/<slug>/` forks, meaningful-variant criteria, iterative finalization workflow, and `.metadesign-archive/` exclusion rules.
3. **Slice 3 — `ai-infra` integration**: Update `skills/design-unslop/SKILL.md`, `skills/brand-guidelines/SKILL.md`, `README.md`, and `AGENTS.md` to reference Metadesign and Metadesign Proposals cleanly.

## Acceptance Criteria

- [x] `skills/metadesign/SKILL.md` exists and covers bootstrap, dev-only gating, registry/home/sidebar, Design System page, Component Showcase pages, and decoupled fixture data.
- [x] `skills/metadesign-proposals/SKILL.md` exists and covers 2-column Before/After layout, tabbed variants, isolated proposal forks, iterative finalization (no blind fork swap), and `.metadesign-archive/` build/typecheck exclusion.
- [x] `skills/design-unslop/SKILL.md` and `skills/brand-guidelines/SKILL.md` reference Metadesign appropriately without breaking standalone usage.
- [x] `README.md` and `AGENTS.md` list/reference the new skills accurately.
- [x] All skill frontmatter and cross-references are valid.

## Progress

- 2026-12-11: Completed `/draft` and `/grill-me` decision discovery; wrote and committed canonical plan in `plans/active/metadesign.md`.
- 2026-12-11: Implemented `skills/metadesign/SKILL.md`, `skills/metadesign-proposals/SKILL.md`, and integrated references across `skills/design-unslop/SKILL.md`, `skills/brand-guidelines/SKILL.md`, `README.md`, and `AGENTS.md`.

## Delivery

- Feature branch `feat/metadesign-skills` ready for PR review and merge. After merge, re-run Antigravity and Codex skill discovery (`skills/adopt-agent`) so both agents pick up `metadesign` and `metadesign-proposals`.
