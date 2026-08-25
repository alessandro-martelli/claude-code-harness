---
description: Converte una "ricetta" (procedura descritta in chat o in un file) in un workflow n8n costruito, validato e caricato sull'istanza locale
---

L'utente ha invocato `/ricetta-n8n`. Obiettivo: trasformare una ricetta (una procedura descritta a parole in questa conversazione, in un file passato come argomento, o incollata adesso) in un workflow n8n funzionante sull'istanza locale (`http://localhost:8080`).

## Prerequisiti (verifica subito, in silenzio)

1. **La ricetta.** Se non è già nel contesto e non c'è un file come argomento, chiedila con UNA domanda e fermati lì.
2. **n8n attivo**: `curl -s -o /dev/null -w "%{http_code}" --max-time 5 http://localhost:8080`. Se non risponde, fermati e di' come avviarlo (Docker).
3. **Libreria pattern**: leggi `_system/n8n-stack/CLAUDE.md` e le skill rilevanti in `_system/n8n-stack/.claude/skills/` (almeno `n8n-workflow-patterns`, `n8n-node-configuration`, `n8n-validation-expert`). L'API key sta in `~/.config/n8n/api_key`: leggila da lì, MAI hardcodarla in file o comandi salvati.

## Fasi (in ordine, nessuna saltata)

### 1. Distilla la ricetta
Riduci la ricetta a: trigger (cosa la fa partire), passi (verbo + oggetto), dati in ingresso/uscita per passo, sistemi esterni toccati. Ambiguità sui passi si chiariscono ORA, non a metà build.

### 2. Progetta
Mappa i passi sui pattern della libreria n8n-stack. Scegli nodi, naming (`[Verbo] [Soggetto]`, mai nomi di default), gestione errori. Presenta il progetto in max 10 righe (nodo per nodo: cosa fa) e chiedi conferma. È l'unico checkpoint umano prima della build.

### 3. Costruisci
Crea il workflow via API n8n (o MCP n8n se attivo nel progetto): nodi, connessioni, naming conforme alla libreria. Il workflow nasce **disattivato**. Credenziali: referenzia quelle esistenti o crea placeholder da collegare a mano, mai inventare secret.

### 4. Valida e testa
- Valida la struttura coi criteri della skill `n8n-validation-expert`.
- Se il trigger lo consente, esegui un test run con dati di esempio e leggi l'esecuzione via API.
- Ogni errore: correggi e rivalida. Massimo 3 giri, poi riporta onestamente cosa resta aperto.

### 5. Consegna
Riporta: nome del workflow, link (`http://localhost:8080/workflow/<id>`), esito di validazione e test, cosa resta da fare a mano (tipicamente: collegare credenziali, attivare). Salva la ricetta distillata in `OUTPUT/` del progetto corrente come `yyyy_mm_dd_AM_Ricetta_<Nome>.md`: il workflow deve avere la sua spec accanto, così è ricostruibile e valutabile.

## Regole
- Mai attivare il workflow senza ok esplicito dell'utente.
- Mai modificare workflow esistenti che la ricetta non cita.
- Servizio esterno non configurato? Il nodo si crea lo stesso con placeholder e si segnala nella consegna.
