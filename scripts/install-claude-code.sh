#!/usr/bin/env bash
# Installs the Dojo for Claude Code from this clone, without a marketplace.
# It links the whole plugin into your skills directory, where Claude Code loads it
# as a skills-directory plugin, so the commands are the same as with the
# marketplace install: /dojo:hub, /dojo:sensei, /dojo:debug...
#
# Usage:
#   ./scripts/install-claude-code.sh             # symlink into ~/.claude/skills/dojo (git pull updates it)
#   ./scripts/install-claude-code.sh --copy      # copy instead of symlink
#   ./scripts/install-claude-code.sh --project   # install into ./.claude/skills/dojo of the current directory
#   ./scripts/install-claude-code.sh --force     # replace an existing ~/.claude/skills/dojo
#   ./scripts/install-claude-code.sh --uninstall
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
plugin="$repo/plugins/dojo"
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
dest="$target/dojo"

# Clean up links from versions before 2.0.0, which linked each skill separately
# (dojo, dojo-sensei, dojo-debug...). Only links that point into this clone are removed.
for link in "$target"/dojo "$target"/dojo-*; do
  if [ -L "$link" ] && [[ "$(readlink "$link")" == "$repo"/plugins/dojo/skills/* ]]; then
    rm "$link"; echo "removed old link $(basename "$link")"
  fi
done

if [ "$uninstall" -eq 1 ]; then
  if [ -L "$dest" ] || [ -d "$dest" ]; then rm -rf "$dest"; echo "removed $dest"; fi
  exit 0
fi

if [ -e "$dest" ] || [ -L "$dest" ]; then
  if [ "$force" -eq 1 ]; then rm -rf "$dest"; else echo "$dest already exists; use --force to replace it." >&2; exit 1; fi
fi

if [ "$mode" = "link" ]; then ln -s "$plugin" "$dest"; else cp -R "$plugin" "$dest"; fi
echo "installed the dojo plugin at $dest"
echo "Start a new Claude Code session and try /dojo:hub profile."
