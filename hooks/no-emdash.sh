#!/usr/bin/env bash
# Guard deterministico anti em-dash: gira come PostToolUse su Write|Edit.
# Se un file appena scritto contiene em-dash (U+2014) o en-dash (U+2013),
# blocca con exit 2 e segnala a Claude di correggere. I trattini normali
# (-) non vengono toccati. Salta file binari/inesistenti.
# Usa perl (sempre presente su macOS): BSD grep non supporta -P/\x{}.
# Path dal JSON su stdin (tool_input.file_path), gestito come stringa singola:
# regge gli spazi nei percorsi (es. "Claude Code"). Fallback: $CLAUDE_FILE_PATHS.
# (Fix del 20 lug 2026: con la sola env var, e col path spezzato sugli spazi,
# il hook era silenziosamente spento sui file del workspace.)

found=0

check() {
  f="$1"
  [ -f "$f" ] || return 0
  grep -Iq . "$f" 2>/dev/null || return 0
  n="$(perl -CSD -ne '$c += () = /[\x{2013}\x{2014}]/g; END{print $c+0}' "$f" 2>/dev/null)"
  if [ -n "$n" ] && [ "$n" -gt 0 ] 2>/dev/null; then
    echo "EM-DASH TROVATO in $f ($n occorrenze). Sostituisci le occorrenze di em-dash / en-dash con virgole, punti o parentesi prima di proseguire." >&2
    found=1
  fi
}

f_stdin="$(jq -r '.tool_input.file_path // empty' 2>/dev/null)"
if [ -n "$f_stdin" ]; then
  check "$f_stdin"
else
  for f in $CLAUDE_FILE_PATHS; do check "$f"; done
fi

[ "$found" -eq 1 ] && exit 2
exit 0
