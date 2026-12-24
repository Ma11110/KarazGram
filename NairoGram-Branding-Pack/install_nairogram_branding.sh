#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || {
  echo "ERROR: Run this script from inside the NairoGram Git repository."
  exit 1
}
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PAYLOAD="$SCRIPT_DIR/payload"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$ROOT/.nairogram-branding-backup/$STAMP"

if [[ ! -f "$ROOT/Telegram/CMakeLists.txt" || ! -d "$PAYLOAD" ]]; then
  echo "ERROR: Repository root or payload not found."
  exit 1
fi

# Work on the dedicated branch created for this change.
BRANCH="$(git -C "$ROOT" branch --show-current)"
if [[ "$BRANCH" != "nairogram-branding" ]]; then
  echo "ERROR: Current branch is '$BRANCH'. Switch first:"
  echo "  git switch nairogram-branding"
  exit 1
fi

mkdir -p "$BACKUP"
copy_asset() {
  local source="$1" destination="$2"
  if [[ ! -f "$ROOT/$destination" ]]; then
    echo "ERROR: Expected project file is missing: $destination"
    exit 1
  fi
  mkdir -p "$BACKUP/$(dirname "$destination")"
  cp -p "$ROOT/$destination" "$BACKUP/$destination"
  cp "$PAYLOAD/$source" "$ROOT/$destination"
  echo "Replaced: $destination"
}

# Validate every destination before modifying any file.
python3 - "$ROOT" "$SCRIPT_DIR/manifest.json" <<'PY'
import json, os, sys
root, manifest = sys.argv[1:]
data = json.load(open(manifest, encoding="utf-8"))
missing = [p for p in data["replacements"] if not os.path.isfile(os.path.join(root,p))]
if missing:
    print("Missing expected project paths:")
    print("\n".join("  "+p for p in missing))
    sys.exit(2)
PY

while IFS=$'\t' read -r destination source; do
  copy_asset "$source" "$destination"
done < <(python3 - "$SCRIPT_DIR/manifest.json" <<'PY'
import json, sys
for dest, src in json.load(open(sys.argv[1], encoding="utf-8"))["replacements"].items():
    print(dest + "\t" + src)
PY
)

echo
echo "Branding assets installed."
echo "Backup: $BACKUP"
echo "Review changes with:"
echo "  git status --short"
echo "  git diff --stat"
echo "Then build/test before committing."
