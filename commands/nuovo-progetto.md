---
description: Scaffolda un nuovo progetto sotto $CLAUDE_PROJECT_DIR/progetti/ compilando CLAUDE.md
argument-hint: [nome-progetto]
---

L'utente ha invocato `/nuovo-progetto` con argomento: `$ARGUMENTS`

Procedura da seguire (rispetta le regole del CLAUDE.md padre del workspace: italiano, tono diretto, no fluff):

## 1. Determina il nome del progetto

- Se `$ARGUMENTS` è vuoto, chiedi all'utente in **una sola frase**: "Come si chiama il nuovo progetto?"
- Prendi quello che dice e fai lo slug: lowercase, spazi → trattini, accenti rimossi (à→a, è→e, ì→i, ò→o, ù→u), elimina caratteri speciali (`[^a-z0-9-]`), collassa trattini multipli.
- Mostra all'utente lo slug risultante. Se è diverso da quello che ha scritto, conferma sinteticamente: "Userò: `<slug>`".

## 2. Verifica conflitti

Usa solo uno slug che rispetti `^[a-z0-9]+(-[a-z0-9]+)*$`. Verifica che il workspace sia quello scelto dall’utente e che progetti sia una directory reale al suo interno. Rifiuta collegamenti simbolici. Se il percorso esiste già, fermati e proponi un altro nome. Non eliminare, spostare o sovrascrivere nulla.

## 3. Crea la cartella

Crea solo la nuova directory con `mkdir "$CLAUDE_PROJECT_DIR/progetti/<slug>"` dopo aver sostituito il segnaposto con lo slug verificato. Se il comando fallisce, fermati. Crea references nella nuova cartella. Usa solo il testo del modello CLAUDE.md dopo averlo controllato. Escludi impostazioni locali, istruzioni estranee, credenziali, collegamenti simbolici e file nascosti. Se il modello non è disponibile, chiedi come procedere.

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

Apri `$CLAUDE_PROJECT_DIR/progetti/<slug>/CLAUDE.md` (Edit/Read) e sostituisci i placeholder:

| Placeholder | Sostituisci con |
|---|---|
| `# [NOME PROGETTO]` | `# <nome originale, non slug>` |
| `[Una riga: cosa è questo progetto.]` | risposta 1 |
| `[1-2 righe: cosa stiamo cercando di ottenere ora.]` | risposta 2 |
| `[formato output: Excel, docx, JSON, codice, ecc.]` | risposta 3 (se data) |
| `[Eventuale approvazione richiesta — chi e per cosa]` | risposta 4 (se data) |
| `[In corso / Bloccato su X / In attesa di Y / Chiuso]` | `In corso (creato YYYY-MM-DD)` con la data odierna |

Per la data, esegui `date +%Y-%m-%d` via Bash per essere sicuro.

## 6. Configurazione

Se il progetto usa n8n, documenta le integrazioni richieste. Non copiare né leggere file di credenziali o configurazioni MCP. Usa segnaposto nella documentazione. L’utente configura separatamente le connessioni e decide quali strumenti attivare.

## 7. Mini-assessment proattivo (importante)

In base a quello che il progetto è (campo 1) e l'obiettivo (campo 2), valuta se rientra in una **tipologia di lavoro nuova** rispetto agli altri progetti già in `Claude Code/progetti/`. Se sì, applica la skill `automation-scouting` (sezione "B — Proattivo") per suggerire massimo 2 customizzazioni utili in 2-3 righe. La skill si attiva da sola se la sua `description` matcha il contesto; se la vedi disponibile, usala — altrimenti procedi col tuo giudizio basato sui pattern descritti in [SKILL.md](.claude/skills/automation-scouting/SKILL.md).

Non insistere. Default di prudenza: se non vedi un fit ovvio, consiglia di aspettare la prima vera occasione di dolore prima di configurare.

## 8. Chiudi sintetico

Comunica all'utente in 3-5 righe:
- ✓ Cartella creata in `Claude Code/progetti/<slug>/`
- ✓ CLAUDE.md compilato
- Mettigli i file di input in `progetti/<slug>/references/`
- Apri Claude Code dentro la cartella per iniziare: `cd "$CLAUDE_PROJECT_DIR/progetti/<slug>"` poi `claude`
- (Eventuali suggerimenti dal punto 7, se ci sono)

Niente padding. Niente "Spero sia utile". Niente emoji se l'utente non le ha usate.
