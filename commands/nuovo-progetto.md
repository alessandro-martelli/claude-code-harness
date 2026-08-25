---
description: Scaffolda un nuovo progetto sotto ~/Desktop/Claude Code/progetti/ copiando _template/ e compilando CLAUDE.md
argument-hint: [nome-progetto]
---

L'utente ha invocato `/nuovo-progetto` con argomento: `$ARGUMENTS`

Procedura da seguire (rispetta le regole del CLAUDE.md padre del workspace: italiano, tono diretto, no fluff):

## 1. Determina il nome del progetto

- Se `$ARGUMENTS` è vuoto, chiedi all'utente in **una sola frase**: "Come si chiama il nuovo progetto?"
- Prendi quello che dice e fai lo slug: lowercase, spazi → trattini, accenti rimossi (à→a, è→e, ì→i, ò→o, ù→u), elimina caratteri speciali (`[^a-z0-9-]`), collassa trattini multipli.
- Mostra all'utente lo slug risultante. Se è diverso da quello che ha scritto, conferma sinteticamente: "Userò: `<slug>`".

## 2. Verifica conflitti

- Controlla se `~/Desktop/Claude Code/progetti/<slug>/` esiste già.
- Se esiste: chiedi "Esiste già. Sovrascrivo? (sì/no)". Se no, annulla. Se sì, `rm -rf` poi continua.

## 3. Copia il template

```bash
cp -r "$CLAUDE_PROJECT_DIR/_template" "$CLAUDE_PROJECT_DIR/progetti/<slug>"
```

(Sostituisci `<slug>` con il nome reale.)

## 4. Raccogli il contesto in UNA sola interazione

Chiedi all'utente, in un singolo messaggio sintetico:

> Cinque info veloci:
> 1. Cos'è il progetto (una riga)
> 2. Obiettivo attuale (1-2 righe)
> 3. Formato output atteso (es: Excel, doc Word, JSON, codice, post LinkedIn) — opzionale
> 4. Approvazione richiesta da chi (es: chi firma l'output) - opzionale, lascia vuoto se nessuno
> 5. Stack tecnico se ce n'è uno specifico (es: n8n, Python, nessuno) — opzionale

Se l'utente non risponde a un campo opzionale, va bene, salta.

## 5. Compila il CLAUDE.md del nuovo progetto

Apri `~/Desktop/Claude Code/progetti/<slug>/CLAUDE.md` (Edit/Read) e sostituisci i placeholder:

| Placeholder | Sostituisci con |
|---|---|
| `# [NOME PROGETTO]` | `# <nome originale, non slug>` |
| `[Una riga: cosa è questo progetto.]` | risposta 1 |
| `[1-2 righe: cosa stiamo cercando di ottenere ora.]` | risposta 2 |
| `[formato output: Excel, docx, JSON, codice, ecc.]` | risposta 3 (se data) |
| `[Eventuale approvazione richiesta — chi e per cosa]` | risposta 4 (se data) |
| `[In corso / Bloccato su X / In attesa di Y / Chiuso]` | `In corso (creato YYYY-MM-DD)` con la data odierna |

Per la data, esegui `date +%Y-%m-%d` via Bash per essere sicuro.

## 6. Setup stack-specifico (se applicabile)

In base al campo 5 (stack tecnico) o a indizi nei campi 1-2, applica il setup necessario:

| Stack rilevato | Azione |
|---|---|
| `n8n` (o varianti: "n8n workflow", "automazione n8n", "MCP n8n") | Copia il `.mcp.json` da `_system/n8n-stack/` nel nuovo progetto:<br>`cp "$CLAUDE_PROJECT_DIR/_system/n8n-stack/.mcp.json" "$CLAUDE_PROJECT_DIR/progetti/<slug>/.mcp.json"`<br>Aggiungi al `CLAUDE.md` del progetto, nella sezione "Regole specifiche del progetto", la riga:<br>`- Stack n8n: vedi \`_system/n8n-stack/CLAUDE.md\` per pattern, naming nodi e MCP collegati.` |
| Altro / vuoto / non riconosciuto | Nessuna azione automatica. |

Se hai un sospetto ma non sei sicuro (es. utente ha scritto "automazione" generica), fai **una sola** domanda secca: "Userai n8n per questo? (sì/no)". Niente di più.

## 7. Mini-assessment proattivo (importante)

In base a quello che il progetto è (campo 1) e l'obiettivo (campo 2), valuta se rientra in una **tipologia di lavoro nuova** rispetto agli altri progetti già in `Claude Code/progetti/`. Se sì, applica la skill `automation-scouting` (sezione "B — Proattivo") per suggerire massimo 2 customizzazioni utili in 2-3 righe. La skill si attiva da sola se la sua `description` matcha il contesto; se la vedi disponibile, usala — altrimenti procedi col tuo giudizio basato sui pattern descritti in [SKILL.md](.claude/skills/automation-scouting/SKILL.md).

Non insistere. Default di prudenza: se non vedi un fit ovvio, consiglia di aspettare la prima vera occasione di dolore prima di configurare.

## 8. Chiudi sintetico

Comunica all'utente in 3-5 righe:
- ✓ Cartella creata in `Claude Code/progetti/<slug>/`
- ✓ CLAUDE.md compilato
- Se hai eseguito lo step 6 per n8n: "✓ MCP n8n configurato (`.mcp.json` copiato). Al primo `claude` dentro la cartella, l'MCP sarà attivo."
- Mettigli i file di input in `progetti/<slug>/references/`
- Apri Claude Code dentro la cartella per iniziare: `cd ~/Desktop/Claude\ Code/progetti/<slug>` poi `claude`
- (Eventuali suggerimenti dal punto 7, se ci sono)

Niente padding. Niente "Spero sia utile". Niente emoji se l'utente non le ha usate.
