---
name: brand-guidelines
description: Enforces project-local brand guidelines and design systems first, using global UI principles to maintain visual consistency and prevent generic AI-generated interfaces.
---

# Brand Guidelines

Ensures every UI change feels cohesive, intentional, and true to the project's brand—never generic AI boilerplate.

## Precedence Rule

1. **Inspect the project first**: Look for brand guidelines, design tokens, theme files, Tailwind/CSS variables, typography scales, component libraries, and existing screens.
2. **Local brand & design system win**: Never introduce competing styling systems, ad-hoc colors, unrequested dividers/taglines/cards, or "expressive" defaults that clash with the project.
3. **Global principles fill gaps**: Apply the baseline below only where the project has no established rule.

## Baseline Principles

- **Intentional hierarchy**: Clear visual weight between primary actions, secondary controls, metadata, and destructive actions.
- **Restrained palette**: Semantic surface/text/border tokens; avoid gratuitous gradients, neon glows, rainbow badges, and excessive shadows.
- **Consistent spacing & rhythm**: Predictable spacing scale; avoid cramped cards or arbitrary margins.
- **Real content & states**: Design for empty, loading, error, and dense-data states—not just an idealized 3-item happy path.
- **Accessible by default**: Readable contrast, keyboard focus states, clear labels, and sensible touch/click targets.
- **Match platform idioms**: Respect web vs. iOS/Android native patterns.
