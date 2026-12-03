#!/usr/bin/env bash
# Compare every pinned skill and bundled guide in skills/build-studio/references/setup.md
# with its upstream HEAD. Prints a Markdown report on stdout.
#   --apply   also move the pins to HEAD and refresh the bundled copies in references/vendor
# Exit 0 = no changes, 10 = changes found (report lists them), other = error.
# It never installs or runs upstream code: it only clones (depth 1), copies files and greps them.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL_DIR="$ROOT/skills/build-studio"
SETUP="$SKILL_DIR/references/setup.md"
VENDOR="$SKILL_DIR/references/vendor"
APPLY=0; [ "${1:-}" = "--apply" ] && APPLY=1
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
changed=0

# Rows of a setup.md table under a "## <heading>" line: prints the cells, '|'-separated, without the header rows.
rows() {
  awk -v h="$1" '$0 ~ "^## " h {f=1; next} /^## /{f=0} f && /^\|/' "$SETUP" | awk 'NR>2' |
    sed -E 's/^\| *//; s/ *\|$//; s/ *\| */|/g; s/`//g'
}

clone() { # repo sha -> dir (shallow clone at that commit)
  local d="$WORK/$(echo "$1@$2" | tr '/@' '__')"
  if [ ! -d "$d" ]; then
    git -c core.autocrlf=false init -q "$d"; git -C "$d" config core.autocrlf false
    git -C "$d" fetch -q --depth 1 "https://github.com/$1" "$2"
    git -C "$d" checkout -q FETCH_HEAD
  fi
  echo "$d"
}

scan() { # dir -> Markdown bullet list of red flags (build-studio's install scan)
  local d="$1" out
  out="$( {
    perl -CSD -ne 'print "$ARGV:$.: hidden Unicode\n" if /[\x{200B}-\x{200D}\x{2060}\x{FEFF}\x{202A}-\x{202E}]/; close ARGV if eof' \
      $(find "$d" -type f -not -path '*/.git/*' -size -2M) 2>/dev/null || true
    grep -rnI --exclude-dir=.git -E '<!--' --include='*.md' "$d" | sed 's/$/  (HTML comment)/' || true
    grep -rnIE --exclude-dir=.git 'curl |wget |ssh |ANTHROPIC_BASE_URL|enableAllProjectMcpServers|settings\.json|billing-header|@latest' "$d" || true
    find "$d" -not -path '*/.git/*' -name 'hooks.json' -printf '%p: registers hooks\n' || true
  } | sed "s#$d/##" | head -40 )"
  if [ -n "$out" ]; then echo "$out" | sed 's/^/  - /'; else echo "  - scan clean"; fi
}

echo "# Upstream changes for build-studio"
echo
echo "Each changed source is listed with a compare link and the install scan of its new files. Read the diff before merging."
echo

# 1. Installed skills: move the pin, scan the named skills at the new commit.
while IFS='|' read -r names repo pin _; do
  [ -n "$repo" ] || continue
  head="$(git ls-remote "https://github.com/$repo" HEAD | cut -f1)"
  [ -n "$head" ] || { echo "- **$repo**: could not read HEAD"; continue; }
  [ "$head" = "$pin" ] && continue
  changed=1
  echo "- **$repo** ($names): [${pin:0:7}...${head:0:7}](https://github.com/$repo/compare/$pin...$head)"
  d="$(clone "$repo" "$head")"
  for n in ${names//,/ }; do
    sd="$(find "$d" -type d -name "$n" -not -path '*/.git/*' | head -1)"
    [ -n "$sd" ] && scan "$sd" || echo "  - skill folder '$n' not found at the new commit"
  done
  [ "$APPLY" = 1 ] && sed -i "s/$pin/$head/g" "$SETUP"
done < <(rows "Install" | awk -F'|' 'NF>=4 && $3 ~ /^[0-9a-f]{40}$/')

# 2. Bundled guides: rebuild the folder from upstream, report if any file differs.
while IFS='|' read -r folder repo pin path _; do
  [ -n "$repo" ] || continue
  head="$(git ls-remote "https://github.com/$repo" HEAD | cut -f1)"
  [ -n "$head" ] || { echo "- **$folder**: could not read HEAD of $repo"; continue; }
  d="$(clone "$repo" "$head")"
  [ -d "$d/$path" ] || { echo "- **$folder**: $path not found in $repo at ${head:0:7}"; changed=1; continue; }
  # Refresh only the files this folder already bundles (SKILL.md is bundled as <folder>.md);
  # upstream files it does not bundle yet are listed for a human decision, never copied.
  new="$WORK/new-$folder"; mkdir -p "$new"; extra=""
  while IFS= read -r f; do
    src="$f"; [ "$f" = "$folder.md" ] && src="SKILL.md"
    if [ -f "$d/$path/$src" ]; then mkdir -p "$new/$(dirname "$f")"; cp "$d/$path/$src" "$new/$f"
    else extra="$extra\n  - upstream removed $src"; fi
  done < <(cd "$VENDOR/$folder" && find . -type f | sed 's#^\./##')
  while IFS= read -r f; do
    [ "$f" = "SKILL.md" ] && continue
    [ -e "$VENDOR/$folder/$f" ] || extra="$extra\n  - new upstream file, not bundled: $f"
  done < <(cd "$d/$path" && find . -type f -name '*.md' | sed 's#^\./##' | head -30)
  if [ -n "$extra" ]; then changed=1; echo "- **vendor/$folder**: upstream file list changed (decide by hand)"; printf '%b\n' "$extra"; fi
  if diff -rq "$new" "$VENDOR/$folder" >/dev/null 2>&1 && [ "$head" = "$pin" ]; then continue; fi
  if diff -rq "$new" "$VENDOR/$folder" >/dev/null 2>&1; then
    [ "$APPLY" = 1 ] && sed -i "s/$pin/$head/g" "$SETUP"   # upstream moved, these files did not
    continue
  fi
  changed=1
  echo "- **vendor/$folder** from $repo/$path: [${pin:0:7}...${head:0:7}](https://github.com/$repo/compare/$pin...$head)"
  { diff -rq "$VENDOR/$folder" "$new" 2>&1 || true; } | sed "s#$WORK/new-##; s#$VENDOR/##; s/^/  - /" | head -20
  scan "$new"
  if [ "$APPLY" = 1 ]; then
    rm -rf "${VENDOR:?}/$folder"; cp -R "$new" "$VENDOR/$folder"
    sed -i "s/$pin/$head/g" "$SETUP"
  fi
done < <(rows "Bundled")

[ "$changed" = 1 ] || echo "No upstream changes."
[ "$changed" = 1 ] && exit 10 || exit 0
