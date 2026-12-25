#!/usr/bin/env bash
# Scan files for common secret patterns before committing.
# Usage: ./scripts/check-secrets.sh [path ...]   (defaults to this repo)
set -euo pipefail

ROOT="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

PATTERNS='(ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----|xox[baprs]-[A-Za-z0-9-]{10,})'

if grep -RInE --exclude-dir=.git --exclude='check-secrets.sh' "$PATTERNS" "$ROOT"; then
  echo "Possible secret found above. Do not commit until it is removed and rotated." >&2
  exit 1
fi

echo "No common secret patterns found in $ROOT"
