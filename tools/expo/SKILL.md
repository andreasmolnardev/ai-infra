---
name: expo
description: Expo development conventions covering Expo Router, managed/CNG workflows, native APIs, and EAS builds/updates.
---

# Expo

Load alongside `external/expo/` skills when working in Expo projects.

## Conventions

- **Prefer CNG (Continuous Native Generation)**: Keep native configuration in `app.json`/`app.config.ts` and config plugins rather than hand-editing `ios/` or `android/` unless the project is intentionally bare.
- **Use Expo SDK packages first**: Prefer first-party `expo-*` modules when available for better compatibility and upgrade paths.
- **EAS awareness**: Distinguish Expo Go, Development Builds, Preview, and Production EAS profiles; never assume a native module works in Expo Go.
- **Verify on target platform**: Confirm changes against the project's typecheck, Metro bundle, and simulator/emulator when UI or native config changes.
