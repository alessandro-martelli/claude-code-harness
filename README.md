# Claude Code Harness

I use a set of small scripts, commands and agent instructions to keep track of changes across Claude Code sessions. This repository contains the reusable parts of that setup.

**Start with [a worked example](examples/quote-follow-up.md).** When should a quote come back to my desk? Follow a rough request through a design review, a short brief, one ticket and seven acceptance cases.

## How recovery works

1. At the start and end of a session, [the checkpoint hook](hooks/checkpoint.sh) builds a snapshot using a temporary Git index.
2. If the tree has changed, the hook records it under `refs/checkpoints/main`. The current branch and staging area stay in place.
3. The [recovery agent](agents/checkpoint-recovery.md) has instructions to restore only the requested paths. Review the diff before keeping the result.

Snapshots include working changes to tracked paths only. New files are excluded until you add them to Git. Review files before staging them. A tracked file can still contain secrets, even if you later add it to .gitignore. Checkpoints are local and provide no off-device backup.

## What is in here

| File | What it does |
|---|---|
| `hooks/naming-output.sh` | On every Write: flags deliverables that break the `yyyy_mm_dd_XX_Name.ext` convention |
| `hooks/no-emdash.sh` | On every Write and Edit: flags em dashes and en dashes after the edit |
| `hooks/checkpoint.sh` | Session start and end: records tracked files to a hidden git ref, never touching the branch |
| `hooks/audit-reminder.sh` | Session start: asks for a workspace audit when the last one is old |
| `agents/checkpoint-recovery.md` | Narrow-mandate subagent: restores files from checkpoint history, as directed by its instructions |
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
