---
description: Review dello stato del workspace Claude Code (rotture, inconsistenze, progetti fantasma, pulizia da fare). On-demand; un hook a inizio sessione ricorda di lanciarlo se è passata più di una settimana
---

L'utente ha invocato `/workspace-audit`. Fai un check completo dello stato del workspace `~/Desktop/Claude Code/` e produci un report sintetico.

Lavora veloce: questo è un check periodico, non un'analisi profonda. Usa Bash/Read/Glob, evita di leggere file molto grandi (usa offset/limit). Nessuna modifica al filesystem, è un check read-only: l'unica scrittura ammessa è il salvataggio del report. Eventuali fix li proporrai alla fine, l'utente deciderà.

## Cosa controllare

### 1. Conformità struttura progetti

Per ogni cartella in `progetti/`:

| Check | Severità | Cosa rilevare |
|---|---|---|
| Manca `CLAUDE.md` | **ROTTURA** | Regola del workspace violata |
| CLAUDE.md contiene placeholder non compilati (`[Una riga: cosa è questo progetto.]`, `[NOME PROGETTO]`, ecc.) | **ROTTURA** | Progetto scaffoldato ma mai compilato |
| Nome cartella non kebab-case (maiuscole, spazi, accenti) | **WARNING** | Naming convention |
| File sciolti nella root del progetto che non sono `CLAUDE.md`, `README.md`, `.mcp.json`, script con nome standard (`build.py`, `transcript.py`, ecc.), o cartelle strutturate (`references/`, `OUTPUT/`, `scripts/`, `templates/`) | **WARNING** | Convention del CLAUDE.md padre |

### 2. Progetti fantasma e archiviabili

| Check | Severità | Cosa rilevare |
|---|---|---|
| `OUTPUT/` vuoto + `references/` vuoto + creazione >14 giorni | **WARNING** | Probabile progetto fantasma |
| Sezione "Stato" nel CLAUDE.md contiene "Chiuso" / "Completato" / "Archiviato" | **INFO** | Candidato per `_archive/<anno>/` |
| Ultima modifica a qualunque file del progetto >60 giorni | **INFO** | Considerare archivio |

### 3. Igiene filesystem

| Check | Severità | Cosa rilevare |
|---|---|---|
| Presenza di `.DS_Store` ovunque nel workspace | **INFO** | Spazzatura macOS, pulibile con `find ~/Desktop/Claude\ Code -name .DS_Store -delete` |
| File `chmod 600` su file di testo non sensibili (es. `.md`, `.docx` di documentazione) | **INFO** | Permessi asimmetrici, probabilmente residui di chmod manuali |
| File con prefisso data ma formato sbagliato (non `yyyy_mm_dd_AM_*`) in `OUTPUT/` | **WARNING** | Naming convention violata |

### 4. Consistenza customizzazioni

| Check | Severità | Cosa rilevare |
|---|---|---|
| `.claude/settings.local.json` con permission ultra-specifiche (>20 entry) | **WARNING** | Da consolidare in pattern broad |
| Slash command in `.claude/commands/` che linkano file/path inesistenti | **ROTTURA** | Broken reference |
| Skill in `.claude/skills/` che linkano file/path inesistenti | **ROTTURA** | Broken reference |
| Entry in MEMORY.md che puntano a file `.md` mancanti | **ROTTURA** | Index disallineato |
| File `.md` in memory/ non referenziati da MEMORY.md | **WARNING** | Memoria orfana |
| File handoff orfano: `*[Hh]andoff*.md` in un progetto (fuori da `_old/`/`_archive/`) senza puntatore nello `## Stato` del suo `CLAUDE.md` | **WARNING** | Handoff write-only: o si travasa l'essenziale nello Stato e si sposta in `OUTPUT/_old/`, o si aggiunge il puntatore. Vedi regola handoff a due livelli nel CLAUDE.md padre |

### 5. n8n-stack health (solo se n8n è in uso)

| Check | Severità | Cosa rilevare |
|---|---|---|
| `~/.config/n8n/api_key` esiste e ha `chmod 600` | **INFO** | Conferma setup MCP n8n |
| File `.mcp.json` in progetti taggati come n8n mancante o malformato | **WARNING** | MCP non si attiverà |

## Formato del report

In italiano, asciutto. Struttura:

```
# Workspace Audit, <data odierna>

## Rotture (da fixare)
- [Progetto/file]: descrizione + comando proposto per fixare

## Warning (vale la pena guardare)
- [Progetto/file]: descrizione

## Info / suggerimenti
- [Progetto/file]: descrizione

## Stato generale
- N progetti attivi: X
- N progetti fantasma sospetti: Y
- N progetti candidati ad archivio: Z
- Pulizia .DS_Store: ~N file
- Ultimo audit (se trovi un precedente in OUTPUT/_audits/): data
```

Se non c'è nulla da segnalare in una sezione, omettila.

## Salvataggio e chiusura

Salva SEMPRE una copia del report in `~/Desktop/Claude Code/OUTPUT/_audits/<yyyy-mm-dd>_workspace_audit.md` (crea la cartella se non esiste; è l'eccezione ammessa: il workspace madre non ha la struttura standard progetto, ma per i propri audit ha un posto fisso). Così ogni audit può confrontarsi col precedente.

Stampa il report anche in chat e chiudi con UNA domanda secca: *"Vuoi che applichi qualcuno di questi fix adesso?"*. Niente di più. L'utente decide cosa toccare e cosa lasciare.

## Promemoria

Non c'è schedulazione automatica. L'hook `SessionStart` `.claude/hooks/audit-reminder.sh` guarda la data dell'ultimo report in `OUTPUT/_audits/` e, se è passata più di una settimana, stampa un promemoria a inizio sessione. Sta a te lanciare `/workspace-audit` quando lo vedi.

Niente padding, niente "Spero sia utile", niente emoji.
