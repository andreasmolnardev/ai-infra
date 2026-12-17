---
name: metadesign-proposals
description: Creates, iterates on, finalizes, and archives live Before/After UI improvement proposals inside a web app's `/metadesign` wiki using isolated proposal forks to explore meaningful design alternatives without drifting from production code.
---

# Metadesign Proposals

Generates live, side-by-side **Before / After** proposal pages under `/metadesign/proposals/<slug>` scoped to a feature or initiative—spanning one or multiple component revisions on a single page—so you can compare real production components against 2–3 genuinely distinct, insightful improvements before iterating on and finalizing the real code.

Works standalone or as the visual exploration step of `skills/design-unslop`.

## Core Principles

- **Feature-scoped proposals**: Scope each `/metadesign` sidebar proposal entry to a feature or initiative (e.g., `/metadesign/proposals/checkout-redesign`), not an individual component. When an initiative revises multiple components, group all of its component revisions on a single proposal page rather than adding a separate sidebar entry per component.
- **Insight over novelty**: Never create variants that are "different for the sake of being different." Each proposed variant must test a concrete structural, ergonomic, or visual hypothesis (e.g., information hierarchy, density, progressive disclosure, interaction model) and yield actionable insight.
- **Zero drift**: Production code is untouched while exploring. The "Before" column renders the real production component; the "After" column renders isolated forks living exclusively under `metadesign/proposals/<slug>/`.
- **Synthesize, don't blindly swap**: Proposals exist to inform a final iteration. After reviewing the proposals, the user prompts the agent to synthesize the best ideas into the real production component—never blindly copy-pasting a fork over production code.
- **Clean archiving**: Once finalized, move the proposal into `.metadesign-archive/<slug>/` (excluded from `tsconfig.json`, linters, and production builds) so it remains a historical log without ever breaking future builds.

## Proposal Page Anatomy (`/metadesign/proposals/<slug>`)

Keep text minimal and let the live rendered components carry the comparison.

### Multi-Component Initiatives
When a feature/initiative spans multiple components, keep them on the same `/metadesign/proposals/<slug>` page:
- Include **top anchor jump links** at the top of the page linking to each component section.
- Stack a separate `ProposalShell` (2-column Before / After) section for each target component, each with its own anchored heading, fixtures, issue list, and variant tabs.

### Layout: 2-Column Before / After (per `ProposalShell` section)
- **Left Column — Before**:
  - Live rendered **real production component** using deterministic fixture props.
  - Directly underneath: a concise, scannable list (2–4 short bullets) of concrete issues to tackle (e.g., weak hierarchy, redundant chrome, cramped action placement, unclear state).
- **Right Column — After**:
  - A compact **tab bar** at the top to switch between proposed variants (typically 2–3 tabs, e.g., `Option A: Inline Actions`, `Option B: Split Summary`, `Option C: Compact Table`).
  - Live rendered **proposed variant** using the **exact same fixture props** as Before so differences are apples-to-apples.
  - Directly underneath: a 1–2 line note explaining what this variant changes and what trade-off or insight it explores.

## Folder & Isolation Rules

```text
metadesign/
└── proposals/
    └── <slug>/
        ├── page.tsx          # 2-column Before/After route view
        ├── fixtures.ts       # Shared deterministic fixture props for Before & After
        ├── variant-a.tsx     # Isolated proposal fork A
        └── variant-b.tsx     # Isolated proposal fork B
```

- **Isolation**: Keep proposal variants self-contained inside `metadesign/proposals/<slug>/`. They may import stable design-system primitives (e.g., `@/components/ui/*`) and shared types/tokens, but must not mutate production components or leak into production routes.
- **Registry**: Add the active proposal to the metadesign registry as a single feature/initiative entry under `Proposals` in the `/metadesign` sidebar and home index (for multi-component proposals, group per-component forks inside `metadesign/proposals/<slug>/` under that one route and registry entry).

## Workflow

### 1. Create a Proposal
1. **Verify Metadesign exists**: If the project does not have `/metadesign` yet, bootstrap the minimal shell using `skills/metadesign` first.
2. **Inspect the target component(s)**: Read the real component(s), their props, and how they are used in the app. Identify concrete issues (referencing `skills/design-unslop` anti-patterns where relevant).
3. **Define shared fixtures**: Create `fixtures.ts` with realistic, deterministic data (including edge cases like long labels or empty states when relevant).
4. **Build 2–3 meaningful variants**: Fork/adapt each target component into `metadesign/proposals/<slug>/variant-*.tsx` (or per-component subfolders/prefixes for multi-component proposals), each testing a distinct structural or visual hypothesis.
5. **Wire the Before/After page**: Render each target component in its own `ProposalShell` section (real component on the left with issue bullets; tabbed variants on the right with brief trade-off notes). For multi-component proposals, stack the `ProposalShell` sections on the single proposal page with top anchor jump links. Register the single feature/initiative proposal in the metadesign index.
6. **Verify live**: Render `/metadesign/proposals/<slug>` in the browser to confirm Before and every After tab render cleanly without layout breakage or console errors.

### 2. Iterate on Feedback
- When the user gives feedback (e.g., "combine the header from Option A with the density of Option B" or "try a third option without the nested card"), either add a new tab in the proposal or iterate directly on the real component if they are ready to finalize.

### 3. Finalize & Archive
When the user asks to finalize the component:
1. **Update the real production component**: Apply the agreed synthesis cleanly to the production component, preserving its public API (or updating call sites intentionally) and reusing existing design tokens/primitives.
2. **Update its showcase** *(if one exists)*: Ensure `/metadesign/components/<slug>` reflects any new variants or states.
3. **Archive the proposal**:
   - Move `metadesign/proposals/<slug>/` to `.metadesign-archive/<slug>/` (keeping a brief `NOTES.md` or keeping the files intact as a historical log).
   - Remove the proposal from the active metadesign registry/sidebar.
   - Verify `.metadesign-archive` is excluded in `tsconfig.json` (and linter/bundler configs) so archived forks never break future builds.
4. **Verify**: Run typecheck/build and inspect the updated production component live.

## Rules

- Scope `/metadesign` sidebar proposals by feature/initiative rather than adding a separate sidebar proposal entry for each individual component.
- Never modify production components while generating initial proposals.
- Never generate trivial variants (e.g., only swapping a border color or corner radius) unless explicitly asked to compare micro-tokens.
- Always use identical fixture data across Before and all After tabs.
- Never leave finalized proposals in active `metadesign/proposals/` where they can drift or fail typecheck later.
