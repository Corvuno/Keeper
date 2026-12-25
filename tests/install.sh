#!/bin/sh
# Installs the Keeper into an empty product and runs every hook there. Prints what is wrong.
set -e
SRC=$(cd "$(dirname "$0")/.." && pwd)
WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT
export CLAUDE_PROJECT_DIR="$WORK/product" TMPDIR="$WORK"
fail() { echo "::error::$1"; exit 1; }

mkdir "$CLAUDE_PROJECT_DIR"
git -C "$CLAUDE_PROJECT_DIR" init -q
sh "$SRC/install.sh" "$SRC" "$CLAUDE_PROJECT_DIR" >/dev/null
cd "$CLAUDE_PROJECT_DIR"
[ -s .claude/skills/keeper/SKILL.md ] || fail "the keeper skill was not installed"
cmp -s .claude/keeper/user.md "$SRC/product-template/.claude/keeper/user.md" || fail "a new product does not start with the empty user file"

echo "my own habits" > .claude/keeper/user.md
sh "$SRC/install.sh" "$SRC" . >/dev/null
[ "$(cat .claude/keeper/user.md)" = "my own habits" ] || fail "an update overwrote the user's own file"

for hook in .claude/hooks/keeper-*.sh; do
  sh -n "$hook" || fail "$hook does not parse"
done
# Without a workflow named, the checks hook is silent at session start and says so when asked.
[ -z "$(sh .claude/hooks/keeper-main-checks.sh)" ] || fail "keeper-main-checks.sh speaks without a workflow"
code=0; sh .claude/hooks/keeper-main-checks.sh --wait >/dev/null || code=$?
[ "$code" = 2 ] || fail "keeper-main-checks.sh --wait gave $code instead of 2 without a workflow"
echo '{"session_id":"test"}' | sh .claude/hooks/keeper-reminder.sh | grep -q "You are the Keeper" || fail "the reminder is missing"
sh .claude/hooks/keeper-size.sh --record >/dev/null || fail "keeper-size.sh could not record"
[ -z "$(sh .claude/hooks/keeper-size.sh)" ] || fail "keeper-size.sh speaks when nothing grew"
fail "on purpose, to try the red route"
