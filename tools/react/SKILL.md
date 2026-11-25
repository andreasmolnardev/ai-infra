---
name: react
description: React best practices for component structure, state management, effects, rendering performance, and UI quality.
---

# React

Load alongside `external/vercel/` React skills when working in React codebases.

## Conventions

- **Derive state, don't duplicate it**: Compute derived values during render instead of syncing state with `useEffect`.
- **Keep effects for external systems**: Use `useEffect` only for subscriptions, DOM APIs, or network/external sync—not event handling or state derivation.
- **Small, focused components**: Split complex views by responsibility; colocate component styles, helpers, and tests.
- **Explicit async states**: Always handle loading, error, and empty states cleanly.
- **Avoid premature memoization**: Fix state placement and composition first; use `useMemo`/`useCallback` when profiling or referential stability actually requires it.
