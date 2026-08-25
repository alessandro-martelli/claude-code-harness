# claude-code-harness

The generic half of the AI development environment I run my own work in, on top of Claude Code. Four hooks, six slash commands, one subagent and two skills, extracted from a working workspace rather than written for display.

The company-specific half stays out: what is here is what transfers.

## The idea

An agent that is merely capable is not yet reliable. The gap is closed by the environment around it, not by better prompting: guardrails that run whether or not the model remembers them, subagents whose mandate is too narrow to drift, a way back when something is overwritten, and a recurring audit that finds the rot before it spreads.

Four principles, each one visible in the files here.

**A rule that depends on the model remembering it is not a rule.** Two hooks fire on every write: one refuses deliverables whose filename breaks the naming convention, one strips the punctuation marks that give away machine-written text. They run after the tool call, so a forgetful session cannot skip them.

**A subagent should have a mandate too narrow to drift.** `checkpoint-recovery` reads checkpoint history and restores the paths it was asked for. It cannot reset, cannot touch the main branch, cannot delete. That is a deliberate limit: recovery is exactly the moment when an over-capable agent does the most damage.

**Safety nets are cheap; regret is not.** A hook commits the whole workspace to a hidden git ref at the start and end of every session. It never touches the working tree or the branch, so it costs nothing and is invisible until the day something is gone.

**Entropy needs a scheduled opponent.** A session-start hook checks how long it has been since the last workspace audit and asks for one when the gap gets wide. The audit itself is a command that looks for broken references, orphan files, projects whose declared state no longer matches reality.

## What is in here

| File | What it does |
|---|---|
| `hooks/naming-output.sh` | On every Write: rejects deliverables that break the `yyyy_mm_dd_XX_Name.ext` convention |
| `hooks/no-emdash.sh` | On every Write and Edit: strips em dashes and en dashes, the most reliable tell of machine-written prose |
| `hooks/checkpoint.sh` | Session start and end: commits the workspace to a hidden git ref, never touching the branch |
| `hooks/audit-reminder.sh` | Session start: asks for a workspace audit when the last one is old |
| `agents/checkpoint-recovery.md` | Narrow-mandate subagent: restores files from checkpoint history, and can do nothing else |
| `commands/nuovo-progetto.md` | Scaffolds a project and writes its instruction file, so no project starts without one |
| `commands/chiudi-progetto.md` | Closes a project: updates its state, archives it, checks for dangling references |
| `commands/workspace-audit.md` | The recurring audit: breakages, inconsistencies, ghost projects, cleanup |
| `commands/checkpoint.md` | Takes a checkpoint on demand |
| `commands/brief.md` | Turns a rough idea into a brief, asking only about the genuine gaps, then executes |
| `commands/ricetta-n8n.md` | Compiles a procedure described in prose into a built and validated n8n workflow, with a validate-and-retry loop and a single human checkpoint |
| `skills/excalidraw-diagram/` | Produces Excalidraw diagrams that make a visual argument, not decoration |
| `skills/automation-scouting/` | Spots when a repeated manual step deserves to become a command, a hook or a skill, and says at which scope it belongs |

`settings.example.json` shows how the four hooks are wired to their events.

## A note on language

The commands and skills are written in Italian, which is the language I work in. They are working tools lifted out of a live workspace, not artefacts written for a repository, and translating them would have meant rewriting rather than extracting. The table above says what each one does; the principles are in the section above it.

## Using them

Copy what you want into your own `.claude/` directory, at the level where it belongs: user level for what is universal, workspace level for what is true across your projects, project level for the rest. That scoping question is what `automation-scouting` exists to answer.

The hooks assume a git repository at `$CLAUDE_PROJECT_DIR` and a `yyyy_mm_dd_XX_Name.ext` naming convention. Both are one line to change.

## Licence

MIT, see [LICENSE](LICENSE).
