#!/usr/bin/env bash
# Builds one .zip per skill in dist/, ready to upload in claude.ai (Customize > Skills).
# Each zip contains the skill folder at its root, as claude.ai requires.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist
for dir in plugins/dojo/skills/*/ examples/*/; do
  name="$(basename "$dir")"
  (cd "$(dirname "$dir")" && zip -qr "$OLDPWD/dist/$name.zip" "$name")
  echo "dist/$name.zip"
done
