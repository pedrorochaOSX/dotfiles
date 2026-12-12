#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC_DIR="$DOTFILES_DIR/configs/nvim"
DEST_DIR="$HOME/.config/nvim"

echo "Configuring Neovim with LazyVim..."
mkdir -p "$DEST_DIR"

if [[ -d "$SRC_DIR" ]]; then
  echo "Copying Neovim configuration to $DEST_DIR..."
  cp -r "$SRC_DIR/." "$DEST_DIR/"
else
  echo "Error: Neovim configs not found at $SRC_DIR"
  exit 1
fi

echo "Neovim configuration complete!"
echo "LazyVim will install plugins on first launch."
