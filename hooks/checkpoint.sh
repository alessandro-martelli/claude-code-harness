#!/usr/bin/env bash
# Paracadute del workspace: snapshot recuperabile dello stato attuale.
# Scrive su un ref nascosto (refs/checkpoints/main): NON è un branch,
# non compare in VS Code, non tocca main/staging/file tuoi, mai push.
# Uso: checkpoint.sh [etichetta]   (session-start | session-end | manuale)
# Recovery: chiedi a Claude in italiano ("recuperami X dal checkpoint di ieri").

DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$DIR" 2>/dev/null || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0   # niente repo -> esci zitto

REF="refs/checkpoints/main"
LABEL="${1:-manuale}"
# Identità dedicata SOLO ai checkpoint (non tocca la tua config git globale)
export GIT_AUTHOR_NAME="claude-checkpoint"    GIT_AUTHOR_EMAIL="checkpoint@local"
export GIT_COMMITTER_NAME="claude-checkpoint" GIT_COMMITTER_EMAIL="checkpoint@local"
# -u: solo il nome, il file lo crea git (un file vuoto preesistente darebbe errore)
TMP_INDEX="$(mktemp -u "${TMPDIR:-/tmp}/cc-idx.XXXXXX")"
trap 'rm -f "$TMP_INDEX"' EXIT

# Albero dallo stato attuale (rispetta .gitignore), su un index usa-e-getta:
# il `git status` dell'utente non cambia di una virgola.
GIT_INDEX_FILE="$TMP_INDEX" git add -A 2>/dev/null || true
TREE="$(GIT_INDEX_FILE="$TMP_INDEX" git write-tree 2>/dev/null)" || exit 0
[ -z "$TREE" ] && exit 0

PARENT="$(git rev-parse -q --verify "$REF" 2>/dev/null || true)"
STAMP="$(date '+%Y-%m-%d %H:%M')"
if [ -n "$PARENT" ]; then
  PARENT_TREE="$(git rev-parse -q --verify "${PARENT}^{tree}" 2>/dev/null || true)"
  # nulla è cambiato dall'ultimo checkpoint -> niente doppioni
  [ "$TREE" = "$PARENT_TREE" ] && exit 0
  COMMIT="$(git commit-tree "$TREE" -p "$PARENT" -m "checkpoint ($LABEL) $STAMP")" || exit 0
else
  COMMIT="$(git commit-tree "$TREE" -m "checkpoint ($LABEL) $STAMP")" || exit 0
fi
git update-ref "$REF" "$COMMIT"
echo "checkpoint salvato ($LABEL, $STAMP)"
