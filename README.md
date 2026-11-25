# AI Infrastructure (`ai-infra`)

Centralized, Git-based AI development infrastructure for coding agents (**T3 Code**, **Codex**, and **OpenCode**).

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
│   ├── plan-management/
│   ├── onboard-project/
│   ├── adopt-agent/
│   ├── brand-guidelines/
│   ├── design-bootstrapping/
│   ├── design-unslop/
│   ├── implementation-verification/
│   ├── implementation-handoff/
│   ├── local-cleanup/
│   ├── repo-cleanup/
│   ├── deployment-verification/
│   ├── development-retrospective/
│   ├── docs-audit/
│   ├── full-stop/
│   └── full-send/
├── stacks/                    # Technology-specific best practices & conventions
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
2. **Stack skills** (`stacks/<tech>/`) — loaded when working in that technology
3. **Global skills** (`skills/<name>/`) — loaded when relevant to the current workflow stage
4. **Global `AGENTS.md`** — concise baseline rules
