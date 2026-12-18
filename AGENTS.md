# Global Agent Instructions

These rules apply across all repositories unless explicitly overridden by a project-local `AGENTS.md` or local skill. Project-local conventions always take precedence.

## Project Knowledge

- Every onboarded project must maintain `AGENTS.md`, `GLOSSARY.md`, and `ARCHITECTURE.md` (plus `DESIGN.md` for UI projects and `docs/adr/` for significant architectural decisions).
- Project-local `AGENTS.md` must reference these documents and specify when to consult them.
- Load project knowledge progressively—never dump every document into context upfront.
- Always challenge ambiguous, overloaded, or conflicting domain terminology; keep `GLOSSARY.md` in pure domain language (file paths, package names, and raw DB/table identifiers belong in `ARCHITECTURE.md`) and use canonical terms across discussions, specs, docs, and code.
- Keep `ARCHITECTURE.md` synchronized with actual implementation and record significant, hard-to-reverse trade-offs as ADRs under `docs/adr/`.
- Update relevant project documentation as part of implementation.

## Drafting & Planning

- **Skills are progressive**: Load only the skills relevant to the current task. Keep skills small, focused, and composable.
- **Draft substantial work**: Use `/draft` (`skills/draft`) to explore, challenge, and specify substantial work. Skip formal drafting for trivial, unambiguous tasks.
- **Investigate first, decide together**: Independently research discoverable facts and similar existing code, contracts, and issues first; walk through unresolved decisions one by one with concrete options and a recommended answer, preferring the host's structured `ask` tool (e.g., T3 Code `ask_question`) when asking questions during drafting or implementation.
- **Plans are specs**: Git-based plans in `plans/active/` are the canonical implementation specifications. Define testing decisions and acceptance criteria before implementation.
- **Drafting ≠ approval to implement**: Creating, drafting, or reviewing a plan does not authorize implementation. When resuming approved work, reopen only decisions affected by material changes.

## Implementation & Delegation

- **Commit approved plans first**: When starting implementation (e.g., `/implement`, `/full-stop`, or `/full-send`) on an approved plan from `/draft`, commit the plan file first if it has uncommitted changes before writing implementation code.
- **Vertical slices**: Prefer independently verifiable vertical (tracer-bullet) implementation slices over horizontal technology-layer assignments (except wide mechanical refactors).
- **Parallel agents**: Execute unblocked slices in parallel where ownership and integration boundaries permit. Multiple agents in a shared checkout require explicit, non-overlapping file ownership; otherwise use isolated worktrees.
- **TDD & continuous verification**: Use test-driven development (`external/matt-pocock/tdd`) where appropriate, testing observable behavior rather than internal implementation details.
- **Goal completion**: Never declare a goal finished because a single phase, scaffold, or happy-path prototype is complete. Keep plan `Progress` and `Delivery` current.

## Verification & Delivery

- **Independent reviews**: For substantial changes, run independent fresh-context reviews against engineering standards and the approved specification (plus design quality for UI changes).
- **Honest verification**: Always verify actual runtime behavior and distinguish between:
  1. Code written
  2. Tests / builds passed
  3. Requirements satisfied
  4. Deployment completed
- **Visual proof for UI work**: For any UI, layout, or styling change, never hand back on tests/build alone—capture and embed rendered screenshots of the affected views as proof (using local dev or dev-only preview routes), and visually inspect them for wasted space, redundant headings/eyebrows, or broken hierarchy before replying.
- **Delivery modes**: Default "complete this goal" uses `/full-stop` (prove, PR, green CI, stop before merge). Only merge and deploy to the homelab when explicitly asked for `/full-send`.
- **Handoffs & Next Steps**: At meaningful milestones, report completed work, remaining tasks, PR status, and deployment steps. Always end coding responses with a short **Next Steps** section.

## Safety, Hygiene & Continuous Improvement

- **Dirty-tree hygiene**: Check `git status` and current branch (`git branch --show-current`) before starting, never revert or overwrite unrelated dirty files, and run a `git diff` self-audit before committing or handing back.
- **Repo cleanup**: Audit branches, PRs, and issues against the repository's actual default branch (accounting for squash-merges and cherry-picks). Remain read-only until explicit user approval.
- **Design systems**: Respect the project's `DESIGN.md`, tokens, and component library first. Use `brand-guidelines` for visual identity, `metadesign` and `metadesign-proposals` for living in-app web design wikis and Before/After component exploration, `design-bootstrapping` (`tools/openpencil`) for mockup-driven exploration, and `design-unslop` to refine UI quality.
- **Continuous improvement**: Capture reusable domain knowledge in project docs, architectural reasoning in ADRs, and workflow improvements via `development-retrospective`—never silently rewrite global instructions or skills without approval.
