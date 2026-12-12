---
description: Salva subito un checkpoint di sicurezza del workspace (snapshot dei soli file tracciati, non tocca main né i tuoi file)
allowed-tools: Bash(bash:*)
---

Esegui ora un checkpoint manuale di sicurezza:

!`bash "$CLAUDE_PROJECT_DIR/.claude/hooks/checkpoint.sh" manuale`

Riferisci l'esito in UNA riga: se sopra compare "checkpoint salvato", confermalo con l'orario; se non compare nulla, di' che non c'era niente di nuovo da salvare (nessuna modifica dall'ultimo checkpoint); se compare un errore, diagnosticalo brevemente.

Per recuperare qualcosa da un checkpoint (file sovrascritto, versione precedente, file cancellato) non improvvisare comandi git in chat: delega all'agente `checkpoint-recovery` (in `.claude/agents/`), che ha il contratto di sicurezza per farlo senza toccare main.
