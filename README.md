# AI Infrastructure (`ai-infra`)

Centralized, Git-based AI development infrastructure for coding agents (**T3 Code**, **Codex**, and **OpenCode**).

## Quick Setup Prompt

Copy and paste this prompt into your coding agent of choice (with this repo cloned locally) to link `AGENTS.md` and all skills into that agent's global configuration:

```text
Read ./skills/adopt-agent/SKILL.md and follow it to adopt this agent into my ai-infra setup.
Inspect my global config and skills directories for this agent first, symlink AGENTS.md and all skills from skills/, tools/, and external/ idempotently (without overwriting any existing non-symlink user files), and verify that all skills are discovered cleanly.
```

## Structure

```text
ai-infra/
├── AGENTS.md                  # Concise global agent instructions
├── TODO.md                    # Implementation roadmap
├── docs/
│   └── skill-authoring.md     # Standard for writing SKILL.md files
├── plans/
│   ├── active/                # Active implementation plans
│   └── archive/               # Completed/retired plans
├── skills/                    # Global, stack-agnostic workflow skills
│   ├── development-workflow/
│   ├── draft/
│   ├── plan-management/
│   ├── onboard-project/
│   ├── adopt-agent/
│   ├── brand-guidelines/
│   ├── design-bootstrapping/
│   ├── design-unslop/
│   ├── metadesign/
│   ├── metadesign-proposals/
│   ├── ux-walkthrough/
│   ├── implementation-verification/
│   ├── implementation-handoff/
│   ├── local-cleanup/
│   ├── repo-cleanup/
│   ├── deployment-verification/
│   ├── development-retrospective/
│   ├── docs-audit/
│   ├── full-stop/
│   └── full-send/
├── tools/                     # Technology, framework, and MCP tool skills
│   ├── openpencil/
│   ├── slopstack/
│   ├── homelab-ops/
│   ├── react/
│   ├── react-native/
│   ├── expo/
│   ├── go/
│   └── docker/
├── external/                  # Version-pinned third-party skills
│   ├── skills.lock.json
│   ├── matt-pocock/
│   ├── expo/
│   ├── vercel/
│   └── other/
└── integrations/              # Harness-specific wiring (T3 Code, Codex, OpenCode)
    ├── t3-code/
    ├── codex/
    └── opencode/
```

## Precedence

1. **Project-local `AGENTS.md` and local skills** (highest priority — extend or override global conventions)
2. **Tool & stack skills** (`tools/<name>/`) — loaded when working with that technology or tool
3. **Global skills** (`skills/<name>/`) — loaded when relevant to the current workflow stage
4. **Global `AGENTS.md`** — concise baseline rules

## User-Facing Commands

| Command | Responsibility |
| --- | --- |
| `/draft` | Discuss, challenge, model domain/ADRs, explore UI, and specify substantial work |
| `/full-stop` | Default delivery: implement, prove, review, open PR, babysit CI, stop before merge |
| `/full-send` | Explicit delivery: complete Full Stop, merge, deploy to homelab, verify live |
| `/onboard-project` | Establish mandatory project knowledge (`AGENTS.md`, `GLOSSARY.md`, `ARCHITECTURE.md`, `DESIGN.md`, `plans/`) |
| `/adopt-agent` | Connect a coding agent to `ai-infra` and validate external skill dependencies |
| `/docs-audit` | Verify project documentation against actual implementation and open fix PR(s) |
| `/repo-cleanup` | Read-only holistic audit of branches, PRs, issues, worktrees, and plans |
| `/development-retrospective` | Capture project knowledge and propose agent workflow improvements |

## Skills Catalog

### Global Workflow Skills (`skills/`)

| Skill | Used For |
| --- | --- |
| [`development-workflow`](skills/development-workflow/SKILL.md) | Orchestrates the 9-stage lifecycle (*Discovery → Draft → Design & Prototyping → Spec & Approval → Vertical Slicing → Implementation → Verification & Review → Delivery → Handoff & Learning*) with a fast path for small tasks. |
| [`draft`](skills/draft/SKILL.md) | Primary entry point (`/draft`) for planning and specifying substantial work; adaptively composes `grilling`, `domain-modeling`, design exploration, optional `wayfinder`, and `plan-management`. |
| [`plan-management`](skills/plan-management/SKILL.md) | Creates, slices (vertical tracer-bullet slices), maintains, and archives Git-based plans in `plans/active/` and `plans/archive/`, separating `draft_completed` from `implementation_approved`. |
| [`onboard-project`](skills/onboard-project/SKILL.md) | Integrates an existing repository into this workflow (`AGENTS.md`, `plans/`, stack references, local commands). |
| [`adopt-agent`](skills/adopt-agent/SKILL.md) | Idempotently symlinks this repo's global `AGENTS.md`, `skills/`, `tools/`, and `external/` skills into a target agent's global config. |
| [`brand-guidelines`](skills/brand-guidelines/SKILL.md) | Establishes and enforces product identity, reusable design tokens, and `DESIGN.md` conventions. |
| [`design-bootstrapping`](skills/design-bootstrapping/SKILL.md) | Brainstorms and builds editable UI mockups for larger projects using OpenPencil MCP (or Slopstack Design) and syncs approvals to the Git plan. |
| [`design-unslop`](skills/design-unslop/SKILL.md) | Reviews and refines interfaces to remove generic AI-generated design patterns and improve visual hierarchy. |
| [`metadesign`](skills/metadesign/SKILL.md) | Bootstraps and maintains a living, dev-only `/metadesign` wiki inside web apps (Design System, custom Component Showcases, and navigation registry). |
| [`metadesign-proposals`](skills/metadesign-proposals/SKILL.md) | Creates, iterates on, finalizes, and archives isolated Before/After UI improvement proposals inside `/metadesign/proposals/<slug>`. |
| [`ux-walkthrough`](skills/ux-walkthrough/SKILL.md) | Audits UIs via task-based cognitive walkthroughs of 4–6 end-to-end user journeys, checking dead ends, destructive-action safety, async recovery, microcopy, and modal/popover ergonomics. |
| [`implementation-verification`](skills/implementation-verification/SKILL.md) | Verifies builds, tests, runtime behavior, stale daemons, UI previews, and plan acceptance criteria with honest 3-bucket reporting and adversarial self-review. |
| [`implementation-handoff`](skills/implementation-handoff/SKILL.md) | Produces structured milestone/end-of-work summaries (completed work, verification status, remaining tasks, PR state, deployment steps) after a `git diff` self-audit. |
| [`local-cleanup`](skills/local-cleanup/SKILL.md) | Post-task cleanup of the working tree: audits `git status`/`git diff`, removes scratch files and stray edits, and tidies task-scoped branches/worktrees. |
| [`repo-cleanup`](skills/repo-cleanup/SKILL.md) | Read-only holistic repo audit surfacing branches ahead of default (including squash-merged/cherry-picked), open PRs, open issues, stale worktrees, and completed plans. |
| [`deployment-verification`](skills/deployment-verification/SKILL.md) | Verifies Docker images, registry tags/digests, service rebuild/restart, health endpoints, and live smoke checks. |
| [`development-retrospective`](skills/development-retrospective/SKILL.md) | Captures repeated agent mistakes (and mid-session `correction-to-rule` proposals) to improve skills or `AGENTS.md` with user approval. |
| [`docs-audit`](skills/docs-audit/SKILL.md) | Verifies every concrete claim in repo docs against the actual codebase and opens focused PR(s) for outdated docs. |
| [`full-stop`](skills/full-stop/SKILL.md) | Default "complete this goal" mode: implement, prove, self-review, open PR, babysit CI, and stop when ready to merge. |
| [`full-send`](skills/full-send/SKILL.md) | Autonomous end-to-end delivery: runs `full-stop`, merges the PR, deploys to the homelab, and verifies the live running service. |

### Tool & Stack Skills (`tools/`)

| Skill | Used For |
| --- | --- |
| [`openpencil`](tools/openpencil/SKILL.md) | Uses OpenPencil MCP during design brainstorming to inspect `.op`/`.pen` docs, build atomic layout mockups, verify geometry/screenshots, and export specs. |
| [`slopstack`](tools/slopstack/SKILL.md) | Shared Slopstack architecture, end-to-end type safety, self-hosted portability, and plan/design sync. |
| [`homelab-ops`](tools/homelab-ops/SKILL.md) | Homelab deployment and service operations (`stacks` CLI, Docker Compose, Caddy, MCP daemons, scoped restarts). |
| [`react`](tools/react/SKILL.md) | React component structure, derived state, effect hygiene, async states, and rendering performance. |
| [`react-native`](tools/react-native/SKILL.md) | React Native platform idioms, virtualized lists, native primitives, and offline/network resilience. |
| [`expo`](tools/expo/SKILL.md) | Expo CNG (`app.config.ts`), first-party `expo-*` SDK packages, EAS profiles, and target-platform checks. |
| [`go`](tools/go/SKILL.md) | Go error wrapping, `context.Context` propagation, small consumer interfaces, structured concurrency, and `go test -race`. |
| [`docker`](tools/docker/SKILL.md) | Multi-stage builds, layer caching, pinned base images, non-root runtimes, SHA/semver tagging, and healthchecks. |

### External Skills (`external/`)

All external skills are vendored snapshots version-pinned by commit SHA in [`external/skills.lock.json`](external/skills.lock.json):

| Source | Vendored Skills |
| --- | --- |
| **Matt Pocock** (`external/matt-pocock/`) | `grilling`, `domain-modeling`, `grill-me`, `grill-with-docs`, `to-spec`, `to-tickets`, `implement`, `tdd`, `code-review`, `diagnosing-bugs`, `wayfinder`, `setup-matt-pocock-skills` |
| **Expo** (`external/expo/`) | `expo-overview`, `expo-router`, `expo-native-ui`, `expo-dev-client`, `eas-workflows`, `eas-update` |
| **Vercel** (`external/vercel/`) | `react-best-practices`, `react-native-skills`, `composition-patterns`, `web-design-guidelines` |
| **Superpowers** (`external/other/superpowers/`) | `systematic-debugging`, `verification-before-completion`, `dispatching-parallel-agents` |
| **Trail of Bits** (`external/other/trail-of-bits/`) | `sharp-edges`, `spec-to-code-compliance`, `supply-chain-risk-auditor` |
