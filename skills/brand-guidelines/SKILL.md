---
name: brand-guidelines
description: Establishes and enforces intentional product identity, visual foundations, reusable design tokens, and DESIGN.md conventions before or during UI implementation.
---

# Brand Guidelines

Establishes a consistent, recognizable, maintainable visual identity and ensures every UI change respects it.

## Precedence Rule

1. **Inspect the project first**: Look for `DESIGN.md`, brand guidelines, design tokens, theme files, Tailwind/CSS variables, typography scales, component libraries, and existing screens.
2. **Local brand & design system win**: Never introduce competing styling systems, ad-hoc colors, or unrequested decorative defaults that clash with the project.
3. **Establish foundations for new/unstructured projects**: When no design system exists yet, define one before building individual screens.

## Establishing Foundations (New Projects)

1. **Understand the product**: Purpose, audience, primary workflows, information density, target platforms, and constraints. Let the product drive the layout—never a generic dashboard template.
2. **Define visual direction**: Brand personality, restrained primary/neutral palette, typography, surface hierarchy, spacing/density, radii, iconography, and motion principles. Offer distinct alternatives when direction is uncertain.
3. **Define reusable conventions**: Navigation, page layouts/headings, buttons/inputs, lists/tables, dialogs/popovers, forms, loading/empty/error states, responsive rules, and light/dark modes. For shadcn-based projects, customize shared tokens and primitives rather than styling screens ad hoc.
4. **Document in `DESIGN.md`**: Keep it concise, actionable, and tied to actual tokens/components (application code remains the source of truth). For web apps, pair `DESIGN.md` with `skills/metadesign` (`/metadesign/design-system`) as the living in-app visual reference.
5. **Unslop pass**: Run `skills/design-unslop` before finalizing foundations to strip out generic AI defaults.

## Default Preferences (When Project Has None)

- Functional, minimal, flat, balanced-to-compact density, content-first layouts.
- Clear headings without redundant descriptions; restrained color and decoration.
- Accessible, responsive, and native to the target platform.
