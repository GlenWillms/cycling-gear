#!/usr/bin/env bash
# Sync content from the bikes knowledge base into bikes-site and push.
# Run from anywhere; paths are relative to this script's location.

set -euo pipefail

SITE="$(cd "$(dirname "$0")" && pwd)"
BIKES="$(cd "$SITE/../bikes" && pwd)"
CONTENT="$SITE/content"

echo "Syncing $BIKES → $CONTENT"

rsync -a --delete "$BIKES/Bikes/"      "$CONTENT/Bikes/"
rsync -a --delete "$BIKES/Components/" "$CONTENT/Components/"
rsync -a --delete "$BIKES/Wearables/"  "$CONTENT/Wearables/"

cp "$BIKES/cycling-pan.md" "$CONTENT/Cycling PAN.md"
cp "$BIKES/relay-pan.md"   "$CONTENT/Relay PAN.md"

cd "$SITE"
git add -A

if git diff --cached --quiet; then
  echo "No changes to publish."
  exit 0
fi

git commit -m "Sync content from bikes repo ($(date +%Y-%m-%d))"
git push
echo "Pushed — GitHub Actions will deploy in ~2 minutes."
echo "Site: https://glenwillms.github.io/cycling-gear/"
