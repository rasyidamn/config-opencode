#!/usr/bin/env bash
# Link this repo as the global OpenCode config (~/.config/opencode).
# For Linux and WSL. Under WSL, use opencode installed inside WSL: a Windows
# install reads the Windows config dir and ignores this link.
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd -P)"
DEST="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"

if OC="$(command -v opencode 2>/dev/null)" && [[ "$OC" == /mnt/* ]]; then
  echo "Warning: 'opencode' resolves to a Windows install ($OC)." >&2
  echo "  It will not read $DEST. Install the Linux build inside WSL:" >&2
  echo "    curl -fsSL https://opencode.ai/install | bash" >&2
  echo "  and make sure it comes before the Windows path in \$PATH." >&2
fi

if [ -L "$DEST" ]; then
  if [ "$(readlink -f "$DEST" || true)" = "$SRC" ]; then
    echo "Already linked: $DEST -> $SRC"; exit 0
  fi
  echo "Replacing old link $DEST -> $(readlink "$DEST")"
  rm "$DEST"
elif [ -e "$DEST" ]; then
  BAK="$DEST.backup.$(date +%Y%m%d%H%M%S)"
  echo "Backing up existing $DEST to $BAK"; mv "$DEST" "$BAK"
  # Keep opencode's local state file (gitignored in this repo).
  if [ -f "$BAK/service.json" ] && [ ! -e "$SRC/service.json" ]; then
    cp -p "$BAK/service.json" "$SRC/service.json"
    echo "Restored service.json from backup"
  fi
fi

mkdir -p "$(dirname "$DEST")"
ln -s "$SRC" "$DEST"
echo "Linked $DEST -> $SRC"
