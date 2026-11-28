#!/usr/bin/env bash
# Builds one .zip per skill in dist/, ready to upload in claude.ai (Customize > Skills).
# claude.ai has no plugin namespaces, so each skill is renamed to dojo-<name>
# (hub -> dojo-hub, sensei -> dojo-sensei...) and its /dojo:<name> references
# become /dojo-<name>. Each zip has the skill folder at its root, as claude.ai requires.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist
work="$(mktemp -d)"; trap 'rm -rf "$work"' EXIT

package() { # <source dir> <final name>
  local src="$1" name="$2"
  mkdir -p "$work/$name"
  cp -R "$src"/. "$work/$name/"
  python3 - "$work/$name/SKILL.md" "$name" <<'PY'
import re, sys
path, name = sys.argv[1], sys.argv[2]
s = open(path).read()
s = re.sub(r'^---\nname: .*\n', f'---\nname: {name}\n', s, count=1)
note = "**Command names:** on claude.ai these skills are installed as `/dojo-<name>` (e.g. `/dojo-sensei`, `/dojo-hub`). In Claude Code the same skills run as `/dojo:<name>`."
s = re.sub(r'^\*\*Command names:\*\*.*$', '@@NOTE@@', s, flags=re.M)
s = s.replace('/dojo:', '/dojo-')
s = re.sub(r'(?<![\w/`-])dojo:(?=[a-z])', 'dojo-', s)
s = s.replace('@@NOTE@@', note)
open(path, 'w').write(s)
PY
  (cd "$work" && zip -qr "$OLDPWD/dist/$name.zip" "$name")
  echo "dist/$name.zip"
}

for dir in plugins/dojo/skills/*/; do
  package "${dir%/}" "dojo-$(basename "$dir")"
done
for dir in examples/*/; do
  package "${dir%/}" "$(basename "$dir")"
done
