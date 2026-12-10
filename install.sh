#!/usr/bin/env bash
# Link this repo as the global OpenCode config (~/.config/opencode).
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
if [ -L "$DEST" ]; then
  echo "Already linked: $DEST -> $(readlink "$DEST")"; exit 0
fi
if [ -e "$DEST" ]; then
  BAK="$DEST.backup.$(date +%Y%m%d%H%M%S)"
  echo "Backing up existing $DEST to $BAK"; mv "$DEST" "$BAK"
fi
mkdir -p "$(dirname "$DEST")"
ln -s "$SRC" "$DEST"
echo "Linked $DEST -> $SRC"
