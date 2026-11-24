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

1. **One responsibility per skill**: Orchestration belongs in `development-workflow`; specialized stages live in their own skills.
2. **Progressive disclosure**: Put large templates, checklists, or scripts in `references/` or `scripts/` inside the skill folder rather than bloating `SKILL.md`.
3. **Local override friendly**: Never hardcode project-specific paths or conventions in global skills; always defer to project-local `AGENTS.md` and local skills.
4. **No silent self-modification**: Improvements discovered during retrospectives are proposed to the user, not auto-applied.
