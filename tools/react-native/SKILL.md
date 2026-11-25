---
name: react-native
description: React Native conventions for mobile UI, navigation, lists, animations, and platform-specific behavior.
---

# React Native

Load alongside `external/expo/` and `external/vercel/` React Native skills when building mobile apps.

## Conventions

- **Respect platform idioms**: Handle iOS and Android differences (safe areas, keyboard avoidance, back navigation, haptics) explicitly.
- **List performance**: Use virtualized lists (`FlashList`/`FlatList`) with stable keys and lightweight item renders for non-trivial lists.
- **No web assumptions**: Do not assume CSS cascade, DOM events, or browser APIs exist; use React Native primitives and layout rules.
- **Offline & flaky network resilience**: Handle slow requests, retries, and optimistic/error states gracefully.
