#!/usr/bin/env bash
# SessionStart: ricorda di lanciare /workspace-audit se e' passata piu' di una
# settimana dall'ultimo. Zero costo, nessun processo in background: e' solo un
# echo a inizio sessione. Legge la data dall'ultimo report in OUTPUT/_audits/.
# Non fa nulla se l'ultimo audit e' recente.

DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
AUDITS="$DIR/OUTPUT/_audits"
[ -d "$AUDITS" ] || exit 0

# Ultima data dai nomi file yyyy-mm-dd_workspace_audit.md
last="$(ls "$AUDITS"/*_workspace_audit.md 2>/dev/null \
        | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' | sort | tail -1)"

if [ -z "$last" ]; then
  echo "PROMEMORIA workspace-audit: non risulta nessun audit registrato. Valuta /workspace-audit."
  exit 0
fi

# Giorni trascorsi (date BSD/macOS)
last_epoch="$(date -j -f "%Y-%m-%d" "$last" +%s 2>/dev/null)" || exit 0
days=$(( ( $(date +%s) - last_epoch ) / 86400 ))

[ "$days" -ge 7 ] && echo "PROMEMORIA workspace-audit: ultimo il $last ($days giorni fa). Valuta /workspace-audit."
exit 0
