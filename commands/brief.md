---
description: Trasforma un'idea grezza in un brief completo (domande solo sui buchi veri) e poi esegue il task
argument-hint: <idea grezza del task>
---

L'utente ha un task importante e vuole specificarlo bene prima di partire, invece di farti indovinare.

**Idea grezza:** $ARGUMENTS

Procedi così:

1. **Contesto prima delle domande.** Leggi il CLAUDE.md del progetto corrente (inclusa la sezione ## Stato), guarda gli output recenti in OUTPUT/ e tieni conto della memory. Formato, naming, audience, regole aziendali, approvazioni: molto è già scritto nel workspace. NON chiedere ciò che è già lì.

2. **Slot del brief** — riempili dal contesto dove puoi:
   - Obiettivo: cosa esiste alla fine che ora non esiste
   - Destinatario e uso reale: chi lo legge/usa, per farci cosa
   - Formato e destinazione: tipo file, dove va salvato, naming
   - Vincoli: regole aziendali, cose da NON fare, approvazioni necessarie
   - Input: file/dati esistenti da usare e dove sono
   - "Fatto bene": criterio concreto di successo

3. **Intervista minima.** Usa AskUserQuestion SOLO per gli slot critici che non riesci a riempire con certezza (max 4 domande in un colpo solo, non a goccia). Se non ci sono buchi, niente domande.

4. **Brief in chiaro.** Mostra il brief compilato in max 8 righe. Le assunzioni non confermate vanno etichettate `[assunzione]`. Se ci sono assunzioni non banali chiedi conferma, altrimenti procedi diretto.

5. **Esegui** il task seguendo il brief. Se durante l'esecuzione emerge un'ambiguità sostanziale non coperta, fermati e chiedi invece di inventare.

Regola dura: ogni riga del brief viene dal workspace o dall'utente. Mai requisiti inventati.
