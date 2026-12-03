#!/usr/bin/env bash
# build-studio first-run setup: install the pinned skills and plugins in references/setup.md.
#   setup.sh            print what would be installed (nothing changes)
#   setup.sh --status   print "needed" or "done" (done = this list was answered before)
#   setup.sh --yes      install, then record the answer
#   setup.sh --decline  record "declined" for this list, install nothing
# The marker is ~/.claude/build-studio/setup.json; a changed list asks again.
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SETUP="$ROOT/references/setup.md"
MARKER_DIR="$HOME/.claude/build-studio"; MARKER="$MARKER_DIR/setup.json"
SKILLS_CLI="skills@1.10.0"
export DISABLE_TELEMETRY=1

rows() { # cells of the table under "## <heading>", '|'-separated, header rows dropped
  awk -v h="$1" '$0 ~ "^## " h "$" {f=1; next} /^## /{f=0} f && /^\|/' "$SETUP" | awk 'NR>2' |
    sed -E 's/^\| *//; s/ *\|$//; s/ *\| */|/g; s/`//g'
}
list_hash() { awk '/^## (Install|Plugins)$/{f=1} /^## (Built in|Bundled|Frozen|Never)/{f=0} f' "$SETUP" | tr -d '\r' | sha256sum | cut -c1-16; }
HASH="$(list_hash)"

record() {
  mkdir -p "$MARKER_DIR"
  printf '{"list":"%s","answer":"%s","date":"%s"}\n' "$HASH" "$1" "$(date -u +%Y-%m-%d)" > "$MARKER"
}

case "${1:-}" in
  --status) grep -q "\"list\":\"$HASH\"" "$MARKER" 2>/dev/null && echo done || echo needed; exit 0 ;;
  --decline) record declined; echo "recorded: declined (asks again when the list changes)"; exit 0 ;;
esac
RUN=0; [ "${1:-}" = "--yes" ] && RUN=1

run() { echo "+ $*"; [ "$RUN" = 1 ] || return 0; "$@" < /dev/null || { echo "FAILED: $*"; fails=$((fails+1)); }; }
fails=0

command -v npx >/dev/null || { echo "npx not found: install Node.js LTS first"; exit 1; }
echo "## Skills (Claude Code and Codex)"
while IFS='|' read -r names repo pin _lic agents _; do
  [ -n "$repo" ] || continue
  set -f; skills=(${names//,/ }); set +f
  case "$agents" in codex) ag=(codex) ;; *) ag=(claude-code codex) ;; esac
  run npx -y "$SKILLS_CLI" add "$repo@$pin" -s "${skills[@]}" -a "${ag[@]}" -g -y
done < <(rows "Install")

echo "## Plugins (Claude Code)"
# The claude CLI: on PATH, or the copy the Claude desktop app bundles on Windows.
CLAUDE_BIN="$(command -v claude || ls -d "${APPDATA:-/nonexistent}"/Claude/claude-code/*/*/claude.exe 2>/dev/null | sort -V | tail -1)"
if [ -n "$CLAUDE_BIN" ]; then
  # Skip plugins already installed from any marketplace, including ones synced from claude.ai.
  # List lines start with a marker symbol (">" or "❯") before the name.
  have="$("$CLAUDE_BIN" plugin list 2>/dev/null </dev/null | sed -nE 's/^[[:space:]]*[^[:alnum:][:space:]]+[[:space:]]+([^@[:space:]]+)@.*/\1/p')"
  have="$have $(find "${APPDATA:-/nonexistent}/Claude/rpm" -path '*/.claude-plugin/plugin.json' -print0 2>/dev/null | xargs -0 -r grep -ohE '"name"[[:space:]]*:[[:space:]]*"[^"]+"' 2>/dev/null | sed -E 's/.*"([^"]+)"$/\1/')"
  mkts="$("$CLAUDE_BIN" plugin marketplace list 2>/dev/null </dev/null | sed -nE 's/^[[:space:]]*[^[:alnum:][:space:]]+[[:space:]]+([^[:space:]]+).*/\1/p')"
  while IFS='|' read -r plugin mkt mrepo _; do
    [ -n "$plugin" ] || continue
    if grep -qwF "$plugin" <<<"$have"; then echo "= $plugin already installed"; continue; fi
    grep -qxF "$mkt" <<<"$mkts" || { run "$CLAUDE_BIN" plugin marketplace add "$mrepo"; mkts="$mkts"$'\n'"$mkt"; }
    run "$CLAUDE_BIN" plugin install "$plugin@$mkt" --scope user
  done < <(rows "Plugins")
else
  echo "No claude CLI found. In Claude Code's message box (not a terminal), type:"
  rows "Plugins" | awk -F'|' '{ if (!seen[$2]++) print "  /plugin marketplace add " $3; print "  /plugin install " $1 "@" $2 }'
fi

if [ "$RUN" = 1 ]; then
  if [ "$fails" -eq 0 ]; then record yes; echo "setup done"; else echo "$fails step(s) failed; marker not written, so setup is offered again"; exit 1; fi
else
  echo "(dry run: nothing installed; run with --yes to install)"
fi
