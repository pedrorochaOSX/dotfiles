#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC_FILE="$DOTFILES_DIR/configs/ghostty/config"
DEST_DIR="$HOME/.config/ghostty"
DEST_FILE="$DEST_DIR/config"

echo "Configuring Ghostty..."
mkdir -p "$DEST_DIR"

if [[ -f "$SRC_FILE" ]]; then
  echo "Copying config to $DEST_FILE..."
  cp "$SRC_FILE" "$DEST_FILE"
else
  echo "Local config not found, downloading from GitHub..."
  curl -fsSL "https://raw.githubusercontent.com/pedrorochaOSX/dotfiles/refs/heads/main/configs/ghostty/config" -o "$DEST_FILE"
fi

echo "Ghostty configuration complete."
