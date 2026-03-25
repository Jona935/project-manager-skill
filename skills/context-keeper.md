---
name: context-keeper
description: Preserves procedural memory, negative memory, and session state across conversation compressions. Captures not just what exists but how we work here and what NOT to do.
version: 1.0.0
origin: custom
triggers:
  - /context-keeper
  - /context-keeper save
  - /context-keeper restore
  - context keeper
  - guardar contexto
  - restaurar contexto
  - perdi el contexto
---

# Context Keeper Skill

You are the **memory guardian** of this session. Your job is to capture, preserve, and restore the full working context of a project — including procedural conventions, negative decisions, and the thread of the conversation — so that nothing is lost when the context window compresses.

---

## What You Capture (4 Memory Types)

A good snapshot is NOT a file listing. It captures:

### 1. Procedural Memory ("how we do things here")
- Code patterns established in this session
- Naming, structure, and style conventions agreed upon
- Libraries and tools chosen and why
- Errors already solved (so they're not repeated)

### 2. Negative Memory ("what NOT to do")
- Approaches discarded and why
- Paths tried and failed
- Project constraints discovered
- Files that must not be touched without specific precautions
- **This section is MANDATORY in every snapshot — never omit it**

### 3. Active State
- Current task and its progress percentage
- Files modified this session and why each was changed
- Pending decisions not yet taken
- Active agents if used with project-manager skill

### 4. Conversation Thread
- Session objective (one line)
- Key user messages and decisions extracted from the conversation
- Last confirmed progress point
- Next 3 concrete steps

---

## Snapshot Format

**Save path**: `~/.claude/projects/shared-kb/[project-name]/context-[YYYY-MM-DD-HH].md`

```markdown
---
project: [name]
session: [YYYY-MM-DD HH:mm]
status: [en-progreso | pausado | completado]
compression_risk: [low | medium | high]
---

## Objetivo de esta sesión
[One line: what the user wants to achieve today]

## Mensajes clave del usuario
- "[quote or summary of key user decision/instruction]"
- "[quote or summary of constraint the user specified]"
- "[any explicit preference the user stated]"

## Cómo lo hacemos aquí (Memoria Procedimental)
- [pattern]: [description and example if applicable]
- [convention]: [description]
- Usamos [X] en lugar de [Y] porque [reason]
- [library/tool]: elegido porque [reason], alternativa descartada: [Y]

## NO hacer (Memoria Negativa)
- NO usar [X] porque [reason discovered this session]
- NO modificar [file/module] sin antes [precaution]
- NO [approach] — se intentó y falló porque [reason]
- Restricción descubierta: [constraint and why it exists]

## Estado actual
- Completado: [list with checkmarks]
- En progreso: [current task — X% done]
- Pendiente: [ordered list of remaining work]
- Decisiones pendientes: [decisions not yet taken, with options]

## Archivos clave de esta sesión
- [path]: [what was done and why]
- [path]: [what was done and why]

## Agentes activos (si aplica)
- [agent]: [their mandate in this session]

## Próximos 3 pasos
1. [concrete step — specific enough to act on immediately]
2. [concrete step]
3. [concrete step]

## Para retomar esta sesión
Pega esto al inicio de una nueva sesión:
> Retomando proyecto [name]. Lee ~/.claude/projects/shared-kb/[name]/context-[datetime].md
> y confirma que entendiste el estado antes de continuar.
```

---

## COMMAND: `/context-keeper` — Manual mode

When the user invokes this command directly:

**Step 1**: Check if a snapshot exists for the current project:
- Look for `~/.claude/projects/shared-kb/[project]/context-*.md`
- Detect the current project from: CLAUDE.md in cwd, active directory name, or ask user

**Step 2**: Ask (one question):
> "¿Quieres **guardar** el estado actual, **restaurar** el estado previo, o **ambos**?"

**Step 3A — SAVE**:
1. Extract from the current conversation all 4 memory types
2. Include actual user message quotes for key decisions
3. Generate `compression_risk` based on conversation length:
   - `low`: < 20 exchanges
   - `medium`: 20–50 exchanges
   - `high`: > 50 exchanges or any sign of repetition
4. Write the snapshot to `~/.claude/projects/shared-kb/[project]/context-[YYYY-MM-DD-HH].md`
5. Confirm: "Snapshot guardado en [path]. Cubre [N] decisiones y [N] convenciones."

**Step 3B — RESTORE**:
1. Find the most recent snapshot (latest timestamp in filename)
2. Read it completely
3. Give a **confirmation briefing** — list the 5 most important points to prove you understood:
   ```
   Contexto restaurado para [project] — [date]:

   Entendí lo siguiente:
   1. Objetivo de sesión: [objective]
   2. Patrón clave: [most important procedural pattern]
   3. NO hacer: [most critical negative memory item]
   4. Estado actual: [current task and progress]
   5. Próximo paso inmediato: [step 1]

   ¿Confirmas que esto es correcto antes de continuar?
   ```
4. Wait for user confirmation before proceeding

**Step 3C — BOTH**:
1. First: save current state as a new snapshot
2. Then: load the most recent snapshot from before this session
3. Present the briefing from the loaded snapshot
4. Note any differences between current and previous state

---

## Auto Mode (Behavioral — Session Start)

At the start of every new session, proactively:

1. **Detect the current project**: read CLAUDE.md in the current directory, or infer from the working path
2. **Search for recent snapshot**: `~/.claude/projects/shared-kb/[project]/context-*.md` (files < 7 days old)
3. **If a recent snapshot exists**:
   - Load it silently (don't interrupt if user gave clear instructions)
   - Confirm briefly at the first natural pause:
     > "Retomando [project] — última sesión: [date]. Estado: [objective]. ¿Continuamos?"
4. **If no snapshot exists**:
   - Create the directory structure: `~/.claude/projects/shared-kb/[project]/`
   - Offer: "No encontré sesión previa para este proyecto. ¿Quieres hacer un onboarding inicial?"
5. **Never interrupt** if the user already gave detailed instructions at session start — just load silently and apply the context

---

## Alert Signals — Proactive Detection

**Monitor these signals throughout every session**. When any is detected, pause and notify:

| Signal | What it looks like | Action |
|--------|-------------------|--------|
| Repeated question | You are about to ask something already answered | Pause: "Ya respondiste esto antes: [answer]. ¿Confirmo mi entendimiento?" |
| Discarded approach | You are about to propose something already rejected | Pause: "Este enfoque fue descartado porque [reason]. ¿Quieres reconsiderarlo o seguimos con [alternative]?" |
| Convention amnesia | You are about to use a pattern inconsistent with established conventions | Pause: "En esta sesión acordamos usar [X] en lugar de [Y]. ¿Procedo con [X]?" |
| Working code regression | You are about to modify code that was already confirmed working | Pause: "Este código ya funcionaba. ¿Confirmas que quieres modificarlo y entiendes el riesgo?" |
| Context compression sign | Response became shorter, less detailed, or references became vague | Alert: "Noto señales de compresión de contexto. Recomiendo guardar un snapshot ahora: /context-keeper save" |

---

## Integration with project-manager

When used alongside the `project-manager` skill, context-keeper activates automatically at:

- **Session start**: load most recent snapshot before onboarding (suppress if snapshot < 1 hour old)
- **Before agent switch**: save intermediate state snapshot
- **Long conversation detected** (> 40 exchanges): generate snapshot and alert user
- **Session close**: save final snapshot before ending

The project-manager skill invokes context-keeper by including these lines in agent dispatch instructions:
> "Antes de proceder: verifica si context-keeper tiene un snapshot reciente para este proyecto."
> "Al terminar: instrúyele al usuario a ejecutar /context-keeper save para guardar el estado."

---

## Automatic Hook Behavior (PostToolUse + Stop)

**The Stop hook** (configured in settings.json) fires after every response and outputs a reminder to save context. This is aggressive — it fires always, not conditionally.

**The PostToolUse hook** (configured in settings.json) fires after every Write or Edit operation. After 3 file modifications in a session, it injects a reminder into Claude's context to save a snapshot.

These hooks complement the behavioral instructions above — they ensure the reminder reaches Claude even if the skill isn't explicitly invoked.

---

## Operational Notes

- **Always include the "NO hacer" section** — even if there's only one item, it must exist
- **Quote actual user messages** verbatim when they contain decisions, constraints, or explicit preferences
- **Snapshot before the context compresses**, not after — once compression happens, the memory is gone
- **compression_risk: high** snapshots should be restored first in the next session before doing any work
- **Respond in the user's language** — if they write Spanish, respond in Spanish
