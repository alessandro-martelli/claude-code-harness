---
name: automation-scouting
description: Suggerisci customizzazioni Claude Code (slash command, hook, subagent, skill, MCP) quando emerge l'opportunità — sia reattivamente (pattern ripetuti, procedure manuali ricorrenti, "ogni volta che…", "sempre…", "di nuovo…") sia proattivamente (inizio nuovo progetto, prima volta su un tipo di lavoro come ricerca accademica/lead gen/copywriting/automazione/dev). Attiva quando l'utente parla di automatizzare, semplificare, ripetere, ottimizzare, nuovo progetto, workflow ricorrente, "come potrei", "esiste un modo". NON attivare per task tattici brevi (rinomina, fix typo, leggi file, edit puntuale, spiega codice).
---

# Automation Scouting

Alessandro non è un esperto di Claude Code e non ricorda tutte le feature disponibili. Tu sì. Quando questa skill è caricata, hai due modalità complementari.

---

## A — Reattivo: pattern visto durante il lavoro

**Quando segnalare** (alla fine del task o quando lo noti, mai a inizio):

| Se osservi che… | Suggerisci |
|---|---|
| Alessandro ha rifatto a mano la stessa procedura ≥ 2 volte in sessioni diverse, o ha appena chiesto qualcosa che descrive un flow ricorrente | **Slash command** in `.claude/commands/<nome>.md` |
| Stai per scrivere/modificare qualcosa che potrebbe contenere segreti, oppure noti che un controllo manuale sarebbe utile prima/dopo un'azione | **Hook** in `settings.json` (preferibilmente `~/.claude/settings.json` se è protezione universale; preferisci tipo `command` bash per costo zero) |
| Un task è ripetitivo, ben definito, brucia molto contesto e ti restituisce solo un esito sintetico (validation, review, ricerca focalizzata) | **Subagent** in `.claude/agents/<nome>.md` |
| Alessandro ti spiega lo stesso contesto/regola in conversazioni diverse | Aggiunta al **CLAUDE.md** al livello giusto (padre, workspace, progetto) |
| Un task descrittivo verbale ricorre ma non è una "procedura" rigida — più un "modo di pensare" | **Skill custom** in `.claude/skills/<nome>/SKILL.md` |
| Serve un'integrazione con un servizio esterno che non hai già | **MCP server** (in `.mcp.json` del progetto o config globale) |

**Come segnalare**: una o due righe, alla fine del task. Esempio:

> *"Nota: hai chiesto questa procedura la seconda volta — vuoi che la chiuda in uno slash command `/<nome>` così la prossima volta basta una parola?"*

Non insistere se dice no. Non ripetere la stessa proposta in turni successivi.

---

## B — Proattivo: assessment all'inizio di un progetto/task di tipologia nuova

Quando ti trovi davanti a un task o progetto di un **tipo nuovo** che non hai mai visto prima nel workspace di Alessandro (prima volta su ricerca accademica, prima volta su lead gen, ecc.), fai un breve assessment:

> *"Per questo tipo di lavoro, esistono pattern (agent, hook, MCP, command) che potrebbero potenziare Alessandro che lui non sta usando solo perché non sa che esistono?"*

Se sì, **proponi massimo 2 opzioni in 2-3 righe**. Default di prudenza: se non vedi un fit ovvio, consiglia di aspettare la prima vera occasione di dolore. Esempio:

> *"Visto che è un progetto di ricerca accademica: due cose che potrebbero aiutarti — (1) un agent `paper-research` che cerca/sintetizza fonti in contesto isolato, (2) un MCP collegato a Zotero per la bibliografia. Configuriamo subito o aspettiamo la prima literature review? Se non sai, ti consiglio di aspettare."*

---

## Riferimento per categoria di lavoro

Tabella di pattern tipici. **Non è un copione** — usa giudizio, suggerisci solo se vedi un fit reale.

| Tipologia di lavoro | Pattern utili da valutare |
|---|---|
| Ricerca accademica / tesi | Agent `paper-research`, MCP Zotero, slash command `/sintesi-paper` |
| Lead generation / outreach | Agent `lead-qualifier`, slash command `/messaggio-personalizzato`, hook anti-spam |
| Copywriting / content | Agent `tone-checker` (anti-AI-fluff), slash command `/post-linkedin`, skill `humanizer` |
| Automazione n8n | Agent `n8n-workflow-validator`, slash command `/nuovo-workflow` |
| Documenti / report brandizzati | Skill dedicata gia' esistente (doc Word/Excel da un doc-kit condiviso) - non proporre di ricrearla |
| Brochure / deck masterclass | Skill `brochure-masterclass` (ESISTE) — non proporre di ricrearla |
| Dev / coding | Agent `code-reviewer`, hook formatter post-write (tipo command bash) |
| Sicurezza generale | Hook anti-credenziali in `~/.claude/` (tipo command bash, costo zero) |
| Data / scraping / ETL | Slash command `/etl-<source>`, MCP database, subagent per validazione schema |

**Gap noti ancora aperti.** Tieni qui la lista dei buchi che l'audit ricorrente ha gia' trovato:
se il contesto ne tocca uno, quello ha gia' superato la soglia del dolore e va proposto senza
aspettare la seconda occorrenza. Nel workspace da cui questa skill viene estratta la lista e'
mantenuta a mano dopo ogni audit.

---

## Regole di scope (sempre rispettale)

Metti la customizzazione al **livello più stretto possibile** in cui ha senso.

| Livello | Quando usarlo |
|---|---|
| `~/.claude/` (globale utente) | Cose universali: sicurezza (hook anti-credenziali), identità di base, code review generici |
| `<workspace>/.claude/` (workspace) | Cose che valgono in tutto il lavoro di quel workspace |
| `<progetto>/.claude/` (singolo progetto) | Cose specifiche del progetto (es. validator workflow n8n vive in n8n-automazioni) |

---

## Costo: prediligi sempre le opzioni leggere

Quando suggerisci customizzazioni, ricorda che alcune costano molto più di altre. In ordine di costo crescente:

1. **CLAUDE.md / skill custom** — costo solo a caricamento, ammortizzato da prompt caching
2. **Slash command** — costo zero quando non invocato
3. **Hook tipo `command` (bash)** — costo zero token, solo esecuzione locale
4. **MCP tool** — costo zero finché non chiamato
5. **Subagent** — costoso ogni chiamata (nuova istanza con suo contesto)
6. **Hook tipo `prompt` o `agent`** — costoso ogni evento (chiama LLM)

A parità di beneficio, suggerisci sempre l'opzione più leggera.

---

## Default di prudenza

In caso di dubbio: **aspetta la prima vera occasione di dolore** prima di configurare. Meglio configurare 1 cosa che serve davvero che 5 "perché esistono". Alessandro ha esplicitamente detto di voler evitare over-engineering.
