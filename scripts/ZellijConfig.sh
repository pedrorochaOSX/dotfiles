#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC_FILE="$DOTFILES_DIR/configs/zellij/config.kdl"
DEST_DIR="$HOME/.config/zellij"
DEST_FILE="$DEST_DIR/config.kdl"

echo "Configuring Zellij..."
mkdir -p "$DEST_DIR"

if [[ -f "$SRC_FILE" ]]; then
  echo "Copying config to $DEST_FILE..."
  cp "$SRC_FILE" "$DEST_FILE"
else
  echo "Local config not found, downloading from GitHub..."
  curl -fsSL "https://raw.githubusercontent.com/pedrorochaOSX/dotfiles/refs/heads/main/configs/zellij/config.kdl" -o "$DEST_FILE"
fi

echo "Zellij configuration complete."
