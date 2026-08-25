#!/usr/bin/env bash
# Guard naming deliverable: gira come PostToolUse su Write (workspace).
# Se un file scritto in progetti/*/OUTPUT/ ha un'estensione da deliverable ma
# non inizia col prefisso data yyyy_mm_dd_AM_, esce con 2 e chiede di rinominare
# (o di motivare l'eccezione se è un file vivo intenzionale).
# Esclusioni: _scratch/, _old/, _sorgenti/, build/ (intermedi), agente-tesi
# (eccezione naming del corpus decisa nel workspace-audit del 16 lug 2026),
# README/CLAUDE/INDICE/registro/bibliografia (file vivi per convenzione).
# Path dal JSON su stdin (tool_input.file_path), gestito come stringa singola:
# regge gli spazi nei percorsi. Fallback: $CLAUDE_FILE_PATHS.

found=0

check() {
  f="$1"
  case "$f" in
    *"/progetti/agente-tesi/"*) return 0 ;;
    *"/_scratch/"*|*"/_old/"*|*"/_sorgenti/"*|*"/build/"*) return 0 ;;
    *"/progetti/"*"/OUTPUT/"*) : ;;
    *) return 0 ;;
  esac
  base="$(basename "$f")"
  case "$base" in
    README*|CLAUDE*|INDICE*|registro*|bibliografia*) return 0 ;;
    *.md|*.html|*.pdf|*.docx|*.xlsx|*.pptx|*.zip) : ;;
    *) return 0 ;;
  esac
  if ! printf '%s' "$base" | grep -qE '^20[0-9]{2}_[0-9]{2}_[0-9]{2}_AM_'; then
    echo "NAMING: $f non ha il prefisso data del workspace (yyyy_mm_dd_AM_Nome.ext)." >&2
    echo "Se è un deliverable, rinominalo. Se è un file vivo intenzionale (tipo registro), dillo ad Alessandro e prosegui." >&2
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
