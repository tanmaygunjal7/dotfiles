#!/usr/bin/env bash
# Safe dotfiles installer for Linux/macOS.
# Dry-run by default. Pass --apply to actually copy files.
# Existing files are backed up with a timestamp before overwriting.
set -euo pipefail

APPLY=0
if [ "${1:-}" = "--apply" ]; then
  APPLY=1
elif [ $# -gt 0 ]; then
  echo "Usage: $0 [--apply]" >&2
  exit 1
fi

SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

# source-relative-path:destination-path
FILES=(
  "git/.gitconfig.example:$HOME/.gitconfig"
  "shell/aliases.sh:$HOME/dotfiles/shell/aliases.sh"
  "vscode/settings.json:$HOME/.config/Code/User/settings.json"
)

for entry in "${FILES[@]}"; do
  src="$SRC_DIR/${entry%%:*}"
  dest="${entry#*:}"
  if [ "$APPLY" -eq 0 ]; then
    echo "[dry-run] would copy $src -> $dest"
    continue
  fi
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ]; then
    cp "$dest" "$dest.bak-$STAMP"
    echo "backed up $dest -> $dest.bak-$STAMP"
  fi
  cp "$src" "$dest"
  echo "copied $src -> $dest"
done

if [ "$APPLY" -eq 0 ]; then
  echo "Dry-run only. Re-run with --apply to install."
else
  echo "Done. Remember to replace the placeholders in ~/.gitconfig."
fi
