---
name: metadesign
description: Bootstraps and maintains a living, in-app `/metadesign` design wiki for web apps—covering the Design System, custom Component Showcases, and navigation to Before/After UI Proposals without drifting from real component code.
---

# Metadesign

Grows a minimal, shadcn-inspired, in-app design wiki (`/metadesign`) directly inside a web application so humans and coding agents can inspect the live design system, browse custom components, and review UI proposals against real component code—without a separate design canvas or static code template.

## Core Principles

- **Code is the source of truth**: Every showcase and "Before" view imports and renders the real production component. Never fork or duplicate production components just to display them.
- **Decouple data from UI**: Render components with deterministic fixture props. If a component relies on routing, queries, or app context, wrap it in a thin local mock/adapter inside the showcase file—never add metadesign branches or flags inside production components.
- **Dev-only by default**: Guard `/metadesign` routes behind a development/env check (e.g., `NODE_ENV === 'development'` or `ENABLE_METADESIGN=true`) returning 404 in production, and lazy-load metadesign routes so experimental code never bloats production bundles.
- **Minimal, flat, shadcn-inspired aesthetic**: Let the components breathe. Avoid marketing copy, decorative chrome, or redundant descriptions.
- **Grows organically**: Adapt to the target app's existing router (Next.js App Router, Vite + TanStack Router, React Router, etc.), styling system (Tailwind/shadcn), and folder conventions.

## Route & Directory Contract

Adapt paths to the app's router while preserving this logical structure:

- **Routes**:
  - `/metadesign` — Minimal home/index page with a clean sidebar and grouped links to Design System, Component Showcases, and active Proposals.
  - `/metadesign/design-system` — Live tokens and base primitives.
  - `/metadesign/components/<slug>` — Dedicated showcase page for a custom component.
  - `/metadesign/proposals/<slug>` — Feature- or initiative-scoped Before/After proposal page (managed by `skills/metadesign-proposals`), spanning one or multiple component revisions on a single page rather than one sidebar entry per component.
- **Source & Registry**:
  - Keep metadesign pages, fixtures, and a lightweight typed registry/manifest (or file-based discovery) under a dedicated `metadesign/` folder (or the router's equivalent route group).
  - The registry drives both the sidebar and the `/metadesign` index page so adding a showcase or proposal automatically surfaces it.
  - Proposal forks live under `metadesign/proposals/<slug>/`; finalized proposals archive to `.metadesign-archive/<slug>/` (excluded from `tsconfig.json`, linters, and production builds).

## Page Anatomy

### 1. Home (`/metadesign`)
- Clean left sidebar listing sections (`Design System`, `Components`, `Proposals`). Keep `Proposals` scoped to features/initiatives rather than individual components.
- Minimal index page with multi-column links to all custom component showcases and active proposals (inspired by shadcn's Components index).

### 2. Design System (`/metadesign/design-system`)
- **Colors & Shades**: Swatches rendered from the app's actual CSS variables / Tailwind tokens (background, foreground, primary, secondary, muted, accent, destructive, borders, semantic scales) with token names.
- **Typography**: Live specimens of the app's configured typefaces, weights, sizes, and heading/body/mono scales.
- **Spacing & Radii**: Visual reference for the app's radius tokens and density rhythm.
- **Base Primitives**: Styled shadcn base components (`Button`, `Badge`, `Input`, `Card`, `Tabs`, `Dialog`, etc.) rendered live with the project's theme applied.

### 3. Component Showcase (`/metadesign/components/<slug>`)
Create a dedicated showcase page for **custom application components** (anything beyond a simple restyle of an existing shadcn primitive):
- **Header**: Component title + 1-line functional description.
- **Live Preview Canvas**: Bordered, neutral preview container rendering the real component across its meaningful variants and states (e.g., default, compact, empty, loading, error, interactive states).
- **Variant / State Switcher**: Tabs or compact controls when a component has distinct modes or states worth toggling.
- **Collapsible Code / Usage** *(optional)*: Compact expandable snippet showing how the component is imported and composed with props.

## Procedures

### Bootstrapping Metadesign in an Existing Web App
1. **Inspect the app**: Identify the framework/router, styling/token setup (`globals.css`, Tailwind config, `DESIGN.md`), and existing shadcn/custom components.
2. **Add dev-only gating & lazy boundary**: Ensure `/metadesign` returns 404 in production unless explicitly enabled via env flag, and lazy-load metadesign views.
3. **Create the layout & registry**: Build the minimal sidebar + `/metadesign` home index backed by a simple typed registry (or file-based discovery).
4. **Build `/metadesign/design-system`**: Wire swatches, typography specimens, and styled shadcn base primitives directly to the app's live theme tokens.
5. **Seed 1–2 high-value custom component showcases**: Pick the app's most important custom components and render them with deterministic fixture props.
6. **Ensure `.metadesign-archive/` is excluded**: Add `.metadesign-archive` to `tsconfig.json` `exclude` (and linter/bundler ignore lists) so future archived proposals never break builds.

### Adding or Updating a Component Showcase
1. Import the real production component directly.
2. Provide deterministic fixture props (decoupled from live APIs/stores); wrap with a minimal local adapter only if context/routing is required.
3. Render meaningful variants and edge states (empty, long text, error, loading) rather than a single happy path.
4. Register the component in the metadesign registry so it appears in the sidebar and home index.

### Implementing a Proposal
1. **Apply changes to production**: Implement the agreed proposal changes in the real production component(s).
2. **Update affected component showcases**: If the proposal updates any component listed under `Components` (`/metadesign/components/<slug>`), update the component showcase shown there (props/fixtures, variants, states, and usage snippet) so it reflects the updated component.
3. **Move to archived proposals**: Move `metadesign/proposals/<slug>/` to `.metadesign-archive/<slug>/` and remove it from active `Proposals` in the metadesign registry/sidebar (keeping `.metadesign-archive` excluded from `tsconfig.json`, linters, and production builds).

## Rules

- Never duplicate or fork production component code for a showcase—only `skills/metadesign-proposals` creates temporary isolated forks.
- When implementing a proposal, move it to archived proposals (`.metadesign-archive/<slug>/`, out of active `Proposals`) and update any affected component listed under `Components` (`/metadesign/components/<slug>`) so its showcase stays accurate.
- Keep `DESIGN.md` concise and synchronized with `/metadesign/design-system` when tokens or conventions change.
- Verify the rendered `/metadesign` pages in the browser (hierarchy, contrast, light/dark mode, no broken imports) before claiming completion.
