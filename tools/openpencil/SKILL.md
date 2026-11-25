---
name: openpencil
description: Guides AI agents in using OpenPencil MCP during design brainstorming to inspect documents, build editable .op/.pen layout mockups in atomic batches, verify geometry/screenshots, and export design specs.
---

# OpenPencil MCP

Primary tool for creating and iterating on declarative, editable UI mockups during design brainstorming (`skills/design-bootstrapping`).

## Core Capabilities

- **Document & scene inspection**: Query active `.op`/`.pen` node trees, pages, layers, styles, and variables (`get_document`, `documents`, `pages`, `tree`, `node`, `query`) before making edits.
- **Batched design mutations**: Construct or update layout hierarchies transactionally via `batch_design` (keep batches small and atomic—around ≤25 operations per batch—so changes stay reviewable and easy to undo).
- **Layout & visual verification**: Run `snapshot_layout`, `analyze`/`lint` (`lint_document`), and `get_screenshot` after building or revising screens to catch clipping, overlaps, overflow, and spacing/contrast issues.
- **Import & export**: Import existing references (SVG, HTML/CSS, `.fig`) or export approved selections as reference JSX/Tailwind/HTML/images while keeping the application repo as the source of truth.

## Brainstorming Workflow

1. **Inspect first**: Read the active document structure (`get_document` / `pages` / `tree`) and load project tokens (`skills/brand-guidelines`) before creating frames.
2. **Build skeleton → content**: Lay out structural frames and navigation first, then populate realistic content and states (default, empty, loading, error)—never placeholder marketing copy.
3. **Explore alternatives**: Put 2–3 distinct structural directions side-by-side on the canvas so the user can compare layouts visually.
4. **Verify before showing**: Check layout geometry (`snapshot_layout` / `lint`) and inspect rendered output (`get_screenshot`) to catch overlaps or clipped text before asking for review.
5. **Apply `design-unslop`**: Strip generic cards, decorative badges, and excessive chrome (`skills/design-unslop`) before finalizing.
6. **Sync decisions**: Record approved frame/page names and design decisions in the active Git plan (`plans/active/...`).
