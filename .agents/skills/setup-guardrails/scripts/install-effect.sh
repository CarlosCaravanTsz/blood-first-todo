#!/usr/bin/env bash
# Install or upgrade the Effect lint pass in a TypeScript project. Idempotent: rerunning changes nothing.
#   install-effect.sh <skill-dir> [project-dir] [--ui]
# project-dir: the directory with the package.json that depends on effect (default: .).
# --ui: the project uses Effect UI (imports of effect/ui*); creates the config with
#       effecttsgo/experimental-api-usage "off" instead of "warn".
# The skill stores the vendored sources as *.ts.tpl so tools that scan the skill folder ignore them; this script strips .tpl.
# Owned files (overwritten on upgrade): scripts/lint-effect.mjs, tools/oxlint/anti-slop/**
# Seed file (created once, never overwritten): .oxlintrc.effect.json
set -euo pipefail
UI=0; ARGS=()
for a in "$@"; do case "$a" in --ui) UI=1 ;; *) ARGS+=("$a") ;; esac; done
SKILL=$(cd "${ARGS[0]:?usage: install-effect.sh <skill-dir> [project-dir] [--ui]}" && pwd)
ROOT=$(cd "${ARGS[1]:-.}" && pwd)
SRC="$SKILL/templates/configs/typescript/effect"
[ -f "$ROOT/package.json" ] || { echo "install-effect: $ROOT/package.json missing" >&2; exit 2; }
grep -q '"effect"' "$ROOT/package.json" || echo "install-effect: warning: $ROOT/package.json does not list effect" >&2
changed=0
put() { # put <src> <dst> <owned|seed>
  mkdir -p "$(dirname "$2")"
  if [ ! -f "$2" ]; then cp "$1" "$2"; echo "created  ${2#$ROOT/}"; changed=1
  elif [ "$3" = owned ] && ! cmp -s "$1" "$2"; then cp "$1" "$2"; echo "updated  ${2#$ROOT/}"; changed=1
  else echo "kept     ${2#$ROOT/}"; fi
}
put "$SRC/lint-effect.mjs" "$ROOT/scripts/lint-effect.mjs" owned
while IFS= read -r f; do
  dest=${f#./}; dest=${dest%.tpl}
  put "$SRC/tools/oxlint/anti-slop/${f#./}" "$ROOT/tools/oxlint/anti-slop/$dest" owned
done < <(cd "$SRC/tools/oxlint/anti-slop" && find . -type f | sort)
if [ ! -f "$ROOT/.oxlintrc.effect.json" ]; then
  cp "$SRC/oxlintrc.effect.json" "$ROOT/.oxlintrc.effect.json"
  if [ "$UI" -eq 1 ]; then
    sed -i.bak 's|"effecttsgo/experimental-api-usage": "warn"|"effecttsgo/experimental-api-usage": "off"|' "$ROOT/.oxlintrc.effect.json"
    rm -f "$ROOT/.oxlintrc.effect.json.bak"
  fi
  echo "created  .oxlintrc.effect.json"; changed=1
else echo "kept     .oxlintrc.effect.json"; fi
[ "$changed" -eq 0 ] && echo "effect lint already installed; nothing changed"
exit 0
