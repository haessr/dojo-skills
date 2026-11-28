#!/usr/bin/env bash
# Installs the Dojo skills as personal (or project) skills for Claude Code,
# so you run them without the plugin prefix: /dojo, /dojo-sensei, /dojo-debug...
#
# Usage:
#   ./scripts/install-claude-code.sh            # symlink into ~/.claude/skills (git pull updates them)
#   ./scripts/install-claude-code.sh --copy     # copy instead of symlink
#   ./scripts/install-claude-code.sh --project  # install into ./.claude/skills of the current directory
#   ./scripts/install-claude-code.sh --force    # replace existing skills with the same name
#   ./scripts/install-claude-code.sh --uninstall
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
target="$HOME/.claude/skills"
mode="link"; force=0; uninstall=0

for arg in "$@"; do
  case "$arg" in
    --copy) mode="copy" ;;
    --project) target="$PWD/.claude/skills" ;;
    --force) force=1 ;;
    --uninstall) uninstall=1 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

mkdir -p "$target"

for dir in "$repo"/plugins/dojo/skills/*/; do
  name="$(basename "$dir")"
  dest="$target/$name"

  if [ "$uninstall" -eq 1 ]; then
    if [ -L "$dest" ] || [ -d "$dest" ]; then rm -rf "$dest"; echo "removed  /$name"; fi
    continue
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ "$force" -eq 1 ]; then rm -rf "$dest"; else echo "skipped  /$name (already exists; use --force to replace)"; continue; fi
  fi

  if [ "$mode" = "link" ]; then ln -s "${dir%/}" "$dest"; else cp -R "${dir%/}" "$dest"; fi
  echo "installed /$name -> $dest"
done

[ "$uninstall" -eq 1 ] || echo "Done. Start a new Claude Code session and try /dojo profile."
