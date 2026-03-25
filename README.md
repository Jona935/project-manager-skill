# project-manager-skill

Two Claude Code skills that work together to orchestrate projects and preserve context across sessions.

| Skill | What it does |
|-------|-------------|
| `project-manager` | Intelligent orchestrator: selects agents, manages the team, drives phases |
| `context-keeper` | Memory guardian: captures procedural memory, negative memory, and session state |

Neither skill writes code. They manage who does, and remember how.

---

## Installation

**Requirements**: Claude Code CLI, bash (Git Bash on Windows works), Node.js

```bash
git clone https://github.com/Jona935/project-manager-skill.git
cd project-manager-skill
bash install.sh
```

The installer copies both skills to `~/.claude/skills/` and creates `~/.claude/projects/shared-kb/`.

For the hooks (auto-reminders on file edits), add the configuration shown by the installer to your `~/.claude/settings.json`, or run `/update-config` in Claude Code.

---

## project-manager

Orchestrates your project without writing code.

```
/project-manager
```

Resume a previous session:
```
/project-manager resume my-project
```

**5-phase workflow:**

| Phase | What happens |
|-------|-------------|
| **1 — Onboarding** | Loads context-keeper snapshot, asks 4 questions: name, path, assets, session goal |
| **2 — Agent selection** | Detects stack from config files, selects agents, waits for your approval |
| **3 — Context snapshot** | Saves state to `~/.claude/projects/shared-kb/[project]/context-[date].md` |
| **4 — Active orchestration** | Dispatches agents with precise mandates, escalates on failures |
| **5 — Knowledge base** | Invokes context-keeper to save snapshot, then saves patterns/solutions/decisions |

**Agent selection matrix:**

| Stack | Agents added automatically |
|-------|---------------------------|
| TypeScript / JS | `typescript-reviewer` |
| React / Next.js | `typescript-reviewer`, `e2e-runner` |
| Python | `python-reviewer` |
| Python + Django | `python-reviewer`, `security-reviewer` |
| Rust | `rust-reviewer`, `rust-build-resolver` |
| Go | `go-reviewer`, `go-build-resolver` |
| Java / Spring | `java-reviewer`, `build-error-resolver` |
| Kotlin | `kotlin-reviewer`, `build-error-resolver` |
| Database (Prisma/SQL) | `database-reviewer` |

---

## context-keeper

Preserves the 4 types of memory that matter most:

1. **Procedural memory** — patterns, conventions, tool choices made this session
2. **Negative memory** — approaches discarded, paths that failed, restrictions discovered *(always present in every snapshot)*
3. **Active state** — current task, modified files, pending decisions
4. **Conversation thread** — session objective, key user quotes, next 3 steps

```
/context-keeper          — choose: save, restore, or both
/context-keeper save     — save current snapshot immediately
```

**Snapshots are saved at:**
```
~/.claude/projects/shared-kb/[project-name]/context-YYYY-MM-DD-HH.md
```

**Auto mode**: at session start, context-keeper silently loads the most recent snapshot (< 7 days old) and confirms: *"Retomando [project] — última sesión: [date]."*

**Alert signals**: context-keeper monitors the session and pauses if it detects:
- A question about to be asked that was already answered
- An approach about to be proposed that was already rejected
- A naming convention being violated
- Working code about to be overwritten without confirmation
- Signs of context compression (shorter, vaguer responses)

**Hooks (aggressive mode):**
- **Stop hook**: fires after every response → terminal reminder to save context
- **PostToolUse hook**: fires after Write/Edit → after 3 file modifications, injects a save reminder into Claude's context

---

## How they work together

```
Session start
  └─ project-manager detects project
       └─ context-keeper loads last snapshot silently

During session
  └─ project-manager dispatches agents
       └─ context-keeper monitors for alert signals
       └─ PostToolUse hook reminds to save after 3+ edits

Session end
  └─ project-manager triggers context-keeper save
       └─ context-keeper writes snapshot with procedural + negative memory
  └─ project-manager saves patterns/solutions/decisions to shared-kb
  └─ Stop hook prints terminal reminder for next session
```

---

## Repository structure

```
project-manager-skill/
├── skills/
│   ├── project-manager.md         # project-manager skill
│   ├── context-keeper.md          # context-keeper skill
│   └── context-keeper-remind.js   # PostToolUse hook script
├── install.sh                     # Installer (bash, cross-platform)
├── README.md
└── CHANGELOG.md
```

---

## What these skills do NOT do

- Write, edit, or delete code in your project
- Integrate with Jira, Linear, Notion, or other PM tools *(planned)*
- Version control snapshots with git *(planned)*
- Delete snapshots automatically — you decide when to clean up
- Replace ECC's `save-session` / `resume-session` — they complement them
