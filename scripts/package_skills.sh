#!/usr/bin/env bash
# Build one zip per skill into dist/ for upload in Claude.ai (Settings → Capabilities → Skills).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/dist"
mkdir -p "$out"
for skill in "$root"/plugins/*/skills/*/; do
  name="$(basename "$skill")"
  (cd "$(dirname "$skill")" && zip -qr "$out/$name.zip" "$name")
  echo "built dist/$name.zip"
done
