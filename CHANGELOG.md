# Changelog

All notable changes to the project-manager-skill toolkit will be documented here.

Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [1.1.0] — 2026-03-25

### Added
- **context-keeper** skill: preserves procedural memory, negative memory, active state, and conversation thread across context compressions
- Snapshot format with 4 memory types including mandatory "NO hacer" section and key user message quotes
- Manual mode: `/context-keeper` with save / restore / both options
- Auto mode: silent snapshot loading at session start for projects with recent snapshots (< 7 days)
- Confirmation briefing on restore: Claude lists 5 key points to prove it understood the context
- 5 alert signals with proactive detection: repeated questions, discarded approaches, convention amnesia, working code regression, context compression signs
- `context-keeper-remind.js`: PostToolUse hook script — counts Write/Edit operations, injects reminder after 3 file modifications (aggressive mode)
- Stop hook in settings.json: fires after every response, always outputs save reminder to terminal
- `compression_risk` field in snapshots: low / medium / high based on conversation length
- project-manager FASE 1 now invokes context-keeper at session start before onboarding
- project-manager FASE 5 now invokes context-keeper before saving to shared-kb
- project-manager monitors > 40 exchanges and triggers proactive snapshot save

### Changed
- `install.sh` updated to install both skills and the remind.js hook script
- `README.md` rewritten to document both skills and their integration

## [1.0.0] — 2026-03-25

### Added
- Initial release of **project-manager** skill
- 5-phase orchestration workflow: Onboarding → Agent Selection → Snapshot → Active Orchestration → Knowledge Base
- Tech stack auto-detection from config files (package.json, pyproject.toml, Cargo.toml, go.mod, pom.xml, composer.json)
- Framework detection inside package.json dependencies (Next.js, React, Vue, Angular, Express, Prisma)
- Agent selection matrix covering TypeScript, Python, Rust, Go, Java, Kotlin stacks
- Context Snapshot system (basic) to resume sessions
- `/project-manager resume [project]` command
- Shared knowledge base structure: `patterns/`, `solutions/`, `decisions/`
- Cross-platform install.sh (bash — Git Bash / WSL on Windows, macOS, Linux)
