# project-manager

A Claude Code skill that acts as an intelligent project orchestrator. It reasons, investigates, selects agents, and manages context across sessions — it does **not** write code.

## What it does

- Onboards projects in 4 questions or fewer
- Detects your tech stack by reading config files (`package.json`, `pyproject.toml`, `Cargo.toml`, etc.)
- Selects and justifies the right agent team for your stack and session goal
- Generates context snapshots so long sessions can resume without losing thread
- Builds a shared knowledge base of patterns, solutions, and decisions across projects

## Installation

**Requirements**: Claude Code CLI, bash (Git Bash on Windows works)

```bash
git clone https://github.com/YOUR_USERNAME/project-manager-skill.git
cd project-manager-skill
bash install.sh
```

That's it. The installer:
1. Copies `skills/project-manager.md` → `~/.claude/skills/project-manager/SKILL.md`
2. Creates `~/.claude/projects/shared-kb/` with `patterns/`, `solutions/`, `decisions/`

## Usage

Start a new project session:
```
/project-manager
```

Resume a previous session by name:
```
/project-manager resume my-project
```

## How it works

The skill runs 5 phases:

| Phase | What happens |
|-------|-------------|
| **1 — Onboarding** | 4 questions: name, existing code path, assets, session goal |
| **2 — Agent selection** | Detects stack, selects agents, asks for your approval |
| **3 — Context snapshot** | Saves state to `~/.claude/projects/shared-kb/[project]/context-[date].md` |
| **4 — Active orchestration** | Dispatches agents with precise instructions, escalates when needed |
| **5 — Knowledge base** | Saves patterns, solutions, and decisions before session ends |

### Agent selection matrix

The skill always includes `planner` + `code-reviewer` and adds agents based on your stack:

| Stack | Agents added |
|-------|-------------|
| TypeScript / JS | `typescript-reviewer` |
| React / Next.js | `typescript-reviewer`, `e2e-runner` |
| Python | `python-reviewer` |
| Python + Django | `python-reviewer`, `security-reviewer` |
| Rust | `rust-reviewer`, `rust-build-resolver` |
| Go | `go-reviewer`, `go-build-resolver` |
| Java / Spring | `java-reviewer`, `build-error-resolver` |
| Kotlin | `kotlin-reviewer`, `build-error-resolver` |
| Database (Prisma/SQL) | `database-reviewer` |

Additional agents are added based on session needs (architecture, TDD, security, E2E, etc.).

### Resuming sessions

Context snapshots are saved at:
```
~/.claude/projects/shared-kb/[project-name]/context-YYYY-MM-DD.md
```

When the conversation grows long, the skill will proactively warn you and instruct you to open a new session with `/project-manager resume [project-name]`.

## Repository structure

```
project-manager-skill/
├── skills/
│   └── project-manager.md   # The skill (source of truth)
├── install.sh               # Installer (bash, cross-platform)
├── README.md
└── CHANGELOG.md
```

## What this skill does NOT do

- Write, edit, or delete code in your project
- Integrate with external tools (Jira, Linear, Notion) — planned for future
- Run a UI or dashboard
- Act as an MCP server — planned for future
