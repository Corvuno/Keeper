#!/bin/sh
# Copies the generic Keeper into a product. Usage: install.sh <keeper checkout> <product root>
# Everything under core/ lands under the product's .claude/ at the same path. Files a previous
# run installed and this one no longer ships are removed. The list of installed files and the
# Keeper commit they came from are kept in .claude/keeper-core.txt.
# The user's own file, .claude/keeper/user.md, is never overwritten with anything of the Keeper's.
# It is only refreshed from the user's own address, when .claude/keeper/user-source.txt holds one.
set -e
SRC="$1"; DST="$2"
[ -d "$SRC/core" ] && [ -d "$DST" ] || { echo "usage: install.sh <keeper checkout> <product root>" >&2; exit 2; }
LIST="$DST/.claude/keeper-core.txt"
USERFILE="$DST/.claude/keeper/user.md"
ADDRESS="$DST/.claude/keeper/user-source.txt"
OLDUSER="$DST/.claude/skills/keeper/user.md"
SHIPPED="63173585 2707"  # cksum of the last user.md that came with the Keeper

mkdir -p "$DST/.claude/keeper"
URL=""
[ -f "$ADDRESS" ] && URL=$(head -n1 "$ADDRESS" | tr -d ' \r')
case "$URL" in https://*)
  TMP=$(mktemp)
  if curl -fsSL --max-time 20 "$URL" -o "$TMP" 2>/dev/null && [ -s "$TMP" ]; then
    cat "$TMP" > "$USERFILE"
  else
    echo "The user's file could not be read from $URL; the copy in the product stays as it was." >&2
  fi
  rm -f "$TMP" ;;
esac
# Until December 2026 the user file sat among the generic files. One a user filled in moves along;
# the one the Keeper shipped held somebody else's habits, so a new user starts from the questions.
if [ ! -f "$USERFILE" ] && [ -f "$OLDUSER" ]; then
  if [ -n "$URL" ] || [ "$(cksum < "$OLDUSER")" != "$SHIPPED" ]; then cp -p "$OLDUSER" "$USERFILE"; fi
fi
[ -f "$USERFILE" ] || cp "$SRC/product-template/.claude/keeper/user.md" "$USERFILE"

# core/skills/keeper/user.md is a signpost for old links and stays out of products.
NEW=$(cd "$SRC/core" && find . -type f | sed 's#^\./##' | grep -vxF 'skills/keeper/user.md' | LC_ALL=C sort)
if [ -f "$LIST" ]; then
  grep -v '^#' "$LIST" | while IFS= read -r f; do
    [ -n "$f" ] || continue
    printf '%s\n' "$NEW" | grep -qxF "$f" || rm -f "$DST/.claude/$f"
  done
fi
printf '%s\n' "$NEW" | while IFS= read -r f; do
  mkdir -p "$DST/.claude/$(dirname "$f")"
  cp -p "$SRC/core/$f" "$DST/.claude/$f"
done
{
  echo "# Generic Keeper files, copied from https://github.com/Corvuno/Keeper. Never edit these here."
  echo "# Source commit: $(git -C "$SRC" rev-parse --short HEAD 2>/dev/null || echo unknown)"
  printf '%s\n' "$NEW"
} > "$LIST"
echo "Keeper installed: $(printf '%s\n' "$NEW" | wc -l | tr -d ' ') files. How the user works is in .claude/keeper/user.md; while it still holds questions, the Keeper asks them in the first conversation."
