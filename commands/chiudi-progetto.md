---
description: Chiude un progetto - aggiorna lo Stato nel CLAUDE.md, lo sposta in _archive/<anno>/ e verifica i riferimenti residui
argument-hint: [nome-progetto]
---

L'utente ha invocato `/chiudi-progetto` con argomento: `$ARGUMENTS`

Procedura (rispetta le regole del CLAUDE.md padre: italiano, tono diretto, no fluff):

## 1. Identifica il progetto

- Se `$ARGUMENTS` è vuoto, elenca le cartelle in `~/Desktop/Claude Code/progetti/` e chiedi in una frase: "Quale progetto chiudo?"
- Verifica che `progetti/<nome>/` esista. Se no, mostra i nomi simili e chiedi conferma.

## 2. Check di sicurezza prima di chiudere

Leggi il `CLAUDE.md` del progetto e controlla:

- La sezione `## Stato` menziona lavori in corso, approvazioni pendenti o consegne non fatte? Se sì, **segnalalo e chiedi conferma esplicita** prima di procedere ("Risulta in attesa di X — chiudo lo stesso?").
- `grep -rl "progetti/<nome>" ~/Desktop/Claude\ Code/progetti/ ~/Desktop/Claude\ Code/.claude/ ~/Desktop/Claude\ Code/CLAUDE.md` — altri progetti o config che puntano a questo path? Se sì, elencali: dopo l'archiviazione quei riferimenti vanno aggiornati a `_archive/<anno>/<nome>` (proponi gli edit).
- Il progetto ha un `.mcp.json` o automazioni attive (n8n, Apps Script, routine)? Se sì, chiedi se le automazioni vanno spente o restano attive.

## 3. Aggiorna lo Stato

Nel `CLAUDE.md` del progetto, riscrivi la sezione `## Stato` così:

```
## Stato
Chiuso il YYYY-MM-DD. <Una riga: esito finale / dove sta l'output consegnato / perché è stato chiuso.>
```

Data odierna via `date +%Y-%m-%d`. L'esito chiedilo all'utente solo se non è deducibile dallo Stato esistente.

## 4. Archivia

```bash
mkdir -p ~/Desktop/Claude\ Code/_archive/<anno>
mv ~/Desktop/Claude\ Code/progetti/<nome> ~/Desktop/Claude\ Code/_archive/<anno>/<nome>
```

`<anno>` = anno corrente. **Non riorganizzare** la struttura interna del progetto: si archivia com'è.

## 5. Igiene memory

Controlla le memory directory (`~/.claude/projects/*/memory/`): se esistono file `project_*` che descrivono questo progetto come "in corso", aggiornali con una riga "Chiuso il YYYY-MM-DD, archiviato in _archive/<anno>/" oppure proponi di eliminarli se non servono più. Aggiorna il relativo `MEMORY.md` se elimini file.

## 6. Chiudi sintetico

3-4 righe: ✓ Stato aggiornato, ✓ spostato in `_archive/<anno>/<nome>`, eventuali riferimenti aggiornati o da aggiornare, eventuali automazioni lasciate attive. Niente padding.
