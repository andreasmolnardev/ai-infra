---
name: global-design-system
description: Teaches agents to discover and follow project-local design systems first, using global UI principles to avoid generic AI-generated interfaces.
---

# Global Design System

Prevent generic, cookie-cutter AI-generated interfaces while respecting each repository's own design language.

## Precedence Rule

1. **Always inspect the target repository first**: Look for design tokens, theme files, Tailwind/CSS variables, component libraries, Figma/Slopstack Design references, and existing screens.
2. **Local conventions win**: Never introduce competing styling systems, ad-hoc colors, or inconsistent spacing when the project already defines them.
3. **Global principles fill gaps**: Apply the rules below only where the project has no established pattern.

## Global UI Principles

- **Intentional hierarchy**: Clear visual weight between primary actions, secondary controls, metadata, and destructive actions.
- **Restrained palette**: Avoid gratuitous gradients, neon glows, rainbow badges, and excessive shadows. Prefer semantic surface/text/border tokens.
- **Consistent spacing & rhythm**: Use a predictable spacing scale; avoid cramped cards or arbitrary margins.
- **Real content & states**: Design for empty, loading, error, and dense-data states—not just an idealized 3-item happy path.
- **Accessible by default**: Maintain readable contrast, keyboard focus states, clear labels, and sensible touch/click targets.
- **Match platform idioms**: Respect web vs. iOS/Android native patterns rather than forcing one onto the other.
