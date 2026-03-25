# Changelog

All notable changes to the project-manager skill will be documented here.

Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [1.0.0] — 2026-03-25

### Added
- Initial release
- 5-phase orchestration workflow: Onboarding → Agent Selection → Snapshot → Active Orchestration → Knowledge Base
- Tech stack auto-detection from config files (package.json, pyproject.toml, Cargo.toml, go.mod, pom.xml, composer.json)
- Framework detection inside package.json dependencies (Next.js, React, Vue, Angular, Express, Prisma)
- Agent selection matrix covering TypeScript, Python, Rust, Go, Java, Kotlin stacks
- Context Snapshot system to resume sessions without losing thread
- `/project-manager resume [project]` command to reload from snapshot
- Shared knowledge base structure: `patterns/`, `solutions/`, `decisions/`
- Knowledge base seeding at session end (patterns, bug solutions, architectural decisions)
- Context compression detection and proactive user warning
- ECC skill recommendation based on project needs
- Cross-platform install.sh (bash — Git Bash / WSL on Windows, macOS, Linux)
