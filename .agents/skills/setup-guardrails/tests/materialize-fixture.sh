#!/usr/bin/env bash
# Copy tests/fixtures/effect-repo to <dest>, stripping the .tpl suffix the skill stores its fixtures under.
#   materialize-fixture.sh <dest>
set -euo pipefail
SRC=$(cd "$(dirname "$0")/fixtures/effect-repo" && pwd)
DEST=${1:?usage: materialize-fixture.sh <dest>}
mkdir -p "$DEST"
( cd "$SRC" && find . -type f ! -name cases.tsv | sort ) | while IFS= read -r f; do
  mkdir -p "$DEST/$(dirname "$f")"
  cp "$SRC/$f" "$DEST/${f%.tpl}"
done
