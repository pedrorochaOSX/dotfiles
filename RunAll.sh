#!/usr/bin/env bash

set -euo pipefail

# Detect whether running locally or piped via curl
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || true)"

if [[ -n "$SCRIPT_DIR" && -d "$SCRIPT_DIR/scripts" ]]; then
  DOTFILES_DIR="$SCRIPT_DIR"
else
  TMP_DIR=$(mktemp -d)
  trap 'rm -rf "$TMP_DIR"' EXIT INT TERM
  echo "Downloading dotfiles archive..."
  curl -fsSL "https://github.com/pedrorochaOSX/dotfiles/archive/refs/heads/main.tar.gz" | tar -xz -C "$TMP_DIR"
  DOTFILES_DIR="$TMP_DIR/dotfiles-main"
fi

declare -A SCRIPT_DESCRIPTIONS=(
  ["InstallPackages.sh"]="Install packages (pacman)"
  ["GitHubAuth.sh"]="Login into GitHub"
  ["ZshConfig.sh"]="Configure zsh shell"
  ["GhosttyConfig.sh"]="Install and configure Ghostty terminal"
  ["ZellijConfig.sh"]="Configure Zellij"
  ["NeovimConfig.sh"]="Configure Neovim"
  ["GetFonts.sh"]="Download and install JetBrainsMono Nerd Font"
  ["GnomeExtensions.sh"]="Install GNOME extensions"
  ["GnomeConfig.sh"]="Apply GNOME settings"
)

SCRIPTS=(
  InstallPackages.sh
  GitHubAuth.sh
  ZshConfig.sh
  GhosttyConfig.sh
  ZellijConfig.sh
  NeovimConfig.sh
  GetFonts.sh
  GnomeExtensions.sh
  GnomeConfig.sh
)

NONINTERACTIVE=0
if [[ "${1:-}" == "--yes" || "${1:-}" == "-y" ]]; then
  NONINTERACTIVE=1
fi

declare -a SELECTED_SCRIPTS=()

ask_script() {
  local script="$1"
  local description="${SCRIPT_DESCRIPTIONS[$script]:-$script}"
  
  echo
  echo "----------------------------------------"
  echo "$description?"
  echo "----------------------------------------"

  while true; do
    printf "[y]es / [n]o / [v]iew / [q]uit: "
    read ans </dev/tty
    
    case "$ans" in
      y|Y|yes|YES|Yes)
        SELECTED_SCRIPTS+=("$script")
        break
        ;;
      n|N|no|NO|No)
        break
        ;;
      v|V|view|VIEW|View)
        echo "---- $script ----"
        if [[ -f "$DOTFILES_DIR/scripts/$script" ]]; then
          cat "$DOTFILES_DIR/scripts/$script"
        elif [[ -f "$DOTFILES_DIR/$script" ]]; then
          cat "$DOTFILES_DIR/$script"
        else
          echo "Script file not found: $script"
        fi
        echo "---- end ----"
        ;;
      q|Q|quit|QUIT|Quit)
        echo "Quitting."
        exit 0
        ;;
      *)
        echo "Please answer y, n, v, or q."
        ;;
    esac
  done
}

run_script() {
  local script="$1"
  local script_path="$DOTFILES_DIR/scripts/$script"
  if [[ ! -f "$script_path" ]]; then
    script_path="$DOTFILES_DIR/$script"
  fi

  if [[ ! -f "$script_path" ]]; then
    echo "Error: $script not found at $script_path"
    return 1
  fi

  echo "Running $script..."
  bash "$script_path"
}

if [[ $NONINTERACTIVE -eq 1 ]]; then
  for s in "${SCRIPTS[@]}"; do
    run_script "$s"
  done
else
  for s in "${SCRIPTS[@]}"; do
    ask_script "$s"
  done
  for s in "${SELECTED_SCRIPTS[@]}"; do
    run_script "$s"
  done
fi

echo
echo "All selected scripts processed."
