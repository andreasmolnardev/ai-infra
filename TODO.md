# AI Infrastructure — Implementation To-Do

Roadmap for turning this repository into a centralized, Git-based AI development infrastructure for coding agents (T3 Code, Codex, OpenCode).

---

## Phase 1: Repository Foundation & Standards

- [x] **Scaffold directory structure**
  - Create `skills/`, `tools/`, `external/`, `integrations/`, and `plans/active/` + `plans/archive/`.
- [x] **Write root `AGENTS.md`**
  - Keep concise; define global behavioral rules (parallel agent file ownership, goal completion standards, verification distinctions, read-only branch cleanup until approval, local-overrides-global precedence).
- [x] **Define skill authoring standard**
  - Document the `SKILL.md` format (YAML frontmatter, triggers, concise/composable Matt Pocock style, progressive disclosure).
- [x] **Add `README.md` and `.gitignore`**
  - Document repo purpose, directory layout, and how projects extend/override global conventions.
- [x] **Make initial commit** on `main`.

---

## Phase 2: Core Workflow Skills (Foundation)

- [x] **Integrate Matt Pocock's `grill-me` skill** (local bootstrap under `external/matt-pocock/grill-me/SKILL.md`, ready to sync with upstream)
  - Required dependency for Plan Management.
- [x] **Create `skills/plan-management/SKILL.md`**
  - Define `plans/active/` and `plans/archive/` conventions (single-file for small features, directory with `plan.md` + subplans for major features).
  - Define required plan template: YAML frontmatter, TL;DR, goal, requirements, phases, acceptance criteria, progress, decisions, delivery info.
  - Enforce mandatory `grill-me` review for newly created plans (skipped when resuming reviewed plans).
  - Explicitly state that creating a plan does not authorize implementation.
- [x] **Create `skills/development-workflow/SKILL.md`**
  - Orchestrate the 8-stage lifecycle: Request → Grill Me → Plan Management → UI Design → Implementation → Verification → Integration → Handoff.
  - Define lightweight fast-path rules for small tasks to avoid planning overhead.
  - Define dependency-aware parallel delegation rules (including shared-checkout file ownership).

---

## Phase 3: UI Design & Slopstack Design Integration

- [x] **Create `skills/global-design-system/SKILL.md`**
  - Teach agents to discover and follow project-local design systems first, with global principles as fallback to avoid generic AI-generated UIs.
- [x] **Create `skills/ui-design-workflow/SKILL.md`**
  - Define the design loop: read plan + local design system → generate editable layout mockups → present alternatives & questions → iterate on feedback → record approved decisions in the Git plan.
  - Integrate **Slopstack Design** MCP as primary backend (declarative, editable mockups) and **Open Pencil MCP** as optional alternative.
  - Keep the application repo as source of truth for implementation; Slopstack Design stores proposals, revisions, and approvals.

---

## Phase 4: Verification, Delivery & Retrospective Skills

- [x] **Create `skills/implementation-verification/SKILL.md`**
  - Enforce clear separation between: code written, tests passed, requirements satisfied, and deployment completed.
  - Prevent premature "done" declarations after a single phase or scaffold.
- [x] **Create `skills/implementation-handoff/SKILL.md`**
  - Standardize milestone/handoff summaries: completed work, remaining tasks, PR status, and deployment steps.
- [x] **Create `skills/git-branch-cleanup/SKILL.md`**
  - Audit branches against the repository's actual default branch.
  - Detect squash-merged and cherry-picked changes.
  - Enforce read-only audit until explicit user approval.
- [x] **Create `skills/deployment-verification/SKILL.md`**
  - Verify Docker images, registry tags, live deployments, and running versions.
- [x] **Create `skills/development-retrospective/SKILL.md`**
  - Analyze repeated agent mistakes and propose skill/instruction improvements (never auto-rewrite without approval).

---

## Phase 5: Tool & Stack Skills (`tools/`)

- [x] **`tools/openpencil/`** — OpenPencil MCP design brainstorming and mockup workflow.
- [x] **`tools/slopstack/`** — Shared Slopstack architecture and development conventions.
- [x] **`tools/homelab-ops/`** — Homelab deployment and service operations.
- [x] **`tools/react/`** — React conventions and patterns.
- [x] **`tools/react-native/`** — React Native conventions.
- [x] **`tools/expo/`** — Expo workflows, native APIs, and EAS conventions.
- [x] **`tools/go/`** — Go project structure, testing, and idioms.
- [x] **`tools/docker/`** — Dockerfile, Compose, and image tagging conventions.

---

## Phase 6: External Third-Party Skills (Version-Pinned)

- [x] **Decide pinning mechanism** — Vendored snapshots + `external/skills.lock.json` lockfile.
- [x] **`external/matt-pocock/`** — Local bootstrap `grill-me` skill + lockfile entries for TDD, debugging, specification verification.
- [x] **`external/expo/`** — Directory + README + lockfile entry for Expo / React Native / EAS skills.
- [x] **`external/vercel/`** — Directory + README + lockfile entry for React / React Native best practices, performance, UI quality.
- [x] **`external/other/`** — Directory + README + lockfile entries for Superpowers and Trail of Bits.

---

## Phase 7: Harness Integrations

- [ ] **`integrations/t3-code/`** — Config, skill discovery/symlinking, and T3 Code-specific instructions.
- [ ] **`integrations/codex/`** — Codex skill/instruction wiring.
- [ ] **`integrations/opencode/`** — OpenCode skill/instruction wiring.
- [ ] **Install / sync script** — Idempotent script to link or install global `AGENTS.md` and skills into each harness on a machine.

---

## Phase 8: Audit, Dogfooding & Iteration

- [x] **Complete T3 Code conversation audit** — Audited past threads and folded behavioral findings (`probe-reality-first`, dirty-tree hygiene, stale-daemon/UI-preview gates, adversarial self-review, mid-session `correction-to-rule`) plus `full-stop` / `full-send` delivery skills.
- [ ] **Dogfood on a real project** — Run the full workflow (Grill Me → Plan → Design → Implement → Verify → Handoff) end-to-end.
- [ ] **Run first Development Retrospective** — Refine skill triggers, trim bloat, and tighten `AGENTS.md`.
