# Antigravity Integration

Adopts this repository's global `AGENTS.md` and skills (`skills/`, `tools/`, `external/`) into Antigravity's global configuration directory.

## Paths

- **Standalone Antigravity (`agy`)**: `~/.gemini/config/`
  - `~/.gemini/config/AGENTS.md` -> `<repo>/AGENTS.md`
  - `~/.gemini/config/skills/<skill-name>` -> `<repo>/{skills,tools,external}/.../<skill-name>`
- **T3 Code Antigravity harness**: When `GEMINI_HOME` is set (as in T3 Code's provider runtime), `${GEMINI_HOME}/config/` is used as the global customization root and is also linked.

## Usage

```bash
bash integrations/antigravity/adopt.sh
```

The script is idempotent, never overwrites existing non-symlink user files, and removes broken symlinks that previously pointed into this repository.
