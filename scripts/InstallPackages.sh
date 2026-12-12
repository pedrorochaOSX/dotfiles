#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

PACKAGES_FILE="$DOTFILES_DIR/configs/packages.txt"
if [[ ! -f "$PACKAGES_FILE" ]]; then
  PACKAGES_FILE="$DOTFILES_DIR/packages.txt"
fi

GITHUB_PACKAGES_URL="https://raw.githubusercontent.com/pedrorochaOSX/dotfiles/refs/heads/main/packages.txt"

echo "Installing packages..."

if [[ -f "$PACKAGES_FILE" ]]; then
  echo "Using local packages file ($PACKAGES_FILE)..."
  sudo pacman -S --needed --noconfirm - < "$PACKAGES_FILE"
else
  echo "Downloading packages.txt from GitHub..."
  curl -sL "$GITHUB_PACKAGES_URL" | sudo pacman -S --needed --noconfirm -
fi

echo "Package installation complete!"
