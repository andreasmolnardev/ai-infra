---
name: design-unslop
description: Reviews and refines user interfaces to remove generic AI-generated design patterns, improve visual hierarchy, and produce restrained, functional, product-specific UIs.
---

# Design Unslop

Framework-agnostic UI review and refinement skill. Works independently with any coding agent—does not require Slopstack Design.

## Design Philosophy

Create interfaces that feel intentionally designed rather than generated:
- Minimal, flat, understated, shadcn-inspired styling.
- Clear visual hierarchy and balanced-to-compact information density.
- Functional, content-first layouts driven by real workflows.
- Consistent typography, spacing, and alignment; native platform conventions where appropriate.

Minimalism does not mean emptiness. Personality does not require decoration.

## Anti-Patterns to Eliminate (Unless Functionally Justified)

- **Layout**: Cards around every piece of content, unnecessary nested containers, generic bento grids, oversized hero sections, excessive padding/whitespace, repetitive dashboard templates, artificially constrained widths. Prefer direct layouts, logical sections, lists, tables, and shared surfaces.
- **Typography & copy**: Oversized headings, redundant descriptions under every heading, unnecessary uppercase/tracking, generic welcome messages, marketing copy inside functional apps, explanations of self-explanatory UI.
- **Visual styling**: Gratuitous gradients, decorative glows/blur blobs, heavy drop shadows, excessive glassmorphism, overly rounded pills everywhere, excessive borders/dividers, arbitrary accent colors. Prefer flat surfaces, subtle contrast, consistent radii, and restrained accents.
- **Components**: Icons next to every heading/action, decorative emojis/sparkles, unnecessary badges/status pills, redundant buttons, artificial placeholder metrics, elaborate empty states for simple screens. Reuse existing design-system components first.
- **Motion**: Unnecessary entrance animations, scroll-triggered reveals, hover scaling/bouncing, flashy transitions. Motion should only communicate state or preserve context.

## Review Workflow

1. **Inspect**: Enumerate all relevant UI views, modals, and style files before reviewing. Understand the app's purpose, primary workflows, existing tokens/components, brand identity, and accessibility needs, and inspect the actual rendered UI whenever possible.
2. **Identify**: Run a dedicated pass across every anti-pattern category listed above (Layout, Typography & copy, Visual styling, Components, Motion) over the full UI surface—using targeted searches (e.g., headings + sibling `<p>` descriptions, badges/pills, hardcoded colors, animations) rather than sampling only the top of large files. Pinpoint concrete issues (where each occurs, why it hurts quality, whether it is systemic, and what a better alternative accomplishes).
3. **Propose**: Group changes into *Straightforward cleanup*, *Structural improvements*, and *Subjective design decisions*, and briefly note any anti-pattern category that was checked and found clean so coverage is explicit. For substantial/subjective changes, offer 2–3 meaningful structural alternatives (not just color/radius tweaks).
4. **Review**: If the web app uses Metadesign (or the user wants live side-by-side comparison), use `skills/metadesign-proposals` to render Before/After variants in `/metadesign/proposals/<slug>`. Otherwise use OpenPencil / Slopstack Design if available, or present concise written proposals in the preview environment.
5. **Implement**: Preserve functionality, reuse existing components/tokens, fix systemic issues at their source, and avoid unrelated refactors.
6. **Verify**: Inspect the rendered UI at relevant viewports (hierarchy, density, contrast, responsiveness, accessibility). Never claim visual verification without actually inspecting the rendered result.

## Visual Verification Loop (Mandatory)

- Never run a CSS-only unslop pass. Capture and inspect rendered screenshots of every affected view before and after edits.
- Explicitly audit above-the-fold space efficiency: flag and remove redundant top rails/breadcrumbs, stacked eyebrow + oversized heading + filler subtitle blocks, and low-density single-column forms.
- Always embed the updated screenshots in chat as proof before handing back.

## Rules

- Do not redesign for its own sake or swap one generic aesthetic for another.
- Never remove useful information to achieve minimalism, and never sacrifice accessibility.
- Project-local `DESIGN.md` and design-system conventions always take precedence.
- Every visual element must have a reason to exist.
- Never sample a few files and call an audit complete—cover all UI surfaces (including secondary modals and long settings files) or explicitly state what was out of scope.
