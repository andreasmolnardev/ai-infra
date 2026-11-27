# Skill Authoring Standard

Skills in this repository follow a concise, composable design philosophy: small, focused, and loaded only when relevant.

## Required Format

Every skill lives in its own directory with a `SKILL.md` file:

```markdown
---
name: skill-name
description: One- or two-sentence trigger description explaining when an agent should load this skill.
---

# Skill Title

Short purpose statement.

## When to Use
- Bullet list of clear activation triggers.

## Rules / Procedure
- Step-by-step instructions or crisp rules.
- Keep it actionable; avoid essays and redundant boilerplate.

## Output / Done Criteria
- What artifact, report, or state transition marks this skill complete.
```

## Guidelines

1. **One responsibility per skill**: Orchestration belongs in `development-workflow` or `draft`; specialized stages live in their own skills.
2. **Compose underlying capabilities directly**: First-party orchestrators (like `draft` and `implementation-verification`) should invoke underlying external capabilities directly (e.g., `grilling`, `domain-modeling`, `code-review`) rather than user-facing wrappers that may restrict automatic invocation.
3. **Track transitive dependencies**: Preserve upstream names and contents under `external/`, pin commit SHAs in `external/skills.lock.json`, and ensure all referenced skills and supporting `references/`/`scripts/` files are vendored.
4. **Progressive disclosure**: Put large templates, checklists, or scripts in `references/` or `scripts/` inside the skill folder rather than bloating `SKILL.md`.
5. **Local override friendly**: Never hardcode project-specific paths or conventions in global skills; always defer to project-local `AGENTS.md` and local skills.
6. **No silent self-modification**: Improvements discovered during retrospectives are proposed to the user, not auto-applied.
