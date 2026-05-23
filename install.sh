#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
MODE="copy"

usage() {
  cat <<'EOF'
Usage: ./install.sh [--copy|--symlink]

Installs this i3 desktop setup into $HOME.
Existing files/directories are backed up under ~/.dotfiles-backup/<timestamp>/.

Options:
  --copy     Copy files into place (default)
  --symlink  Symlink files/directories from this repo into place
EOF
}

case "${1:-}" in
  ""|--copy) MODE="copy" ;;
  --symlink) MODE="symlink" ;;
  -h|--help) usage; exit 0 ;;
  *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
esac

install_path() {
  local rel="$1"
  local src="$REPO_DIR/$rel"
  local dst="$HOME/$rel"

  [ -e "$src" ] || return 0
  mkdir -p "$(dirname "$dst")" "$BACKUP_DIR/$(dirname "$rel")"

  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$BACKUP_DIR/$rel"
    echo "Backed up: ~/$rel -> $BACKUP_DIR/$rel"
  fi

  if [ "$MODE" = "symlink" ]; then
    ln -s "$src" "$dst"
    echo "Linked: ~/$rel -> $src"
  else
    if [ -d "$src" ]; then
      mkdir -p "$dst"
      rsync -a "$src/" "$dst/"
    else
      cp -a "$src" "$dst"
    fi
    echo "Copied: ~/$rel"
  fi
}

install_path ".config/i3"
install_path ".config/polybar"
install_path ".config/picom"
install_path ".config/rofi"
install_path ".config/alacritty"
install_path ".config/kitty"
install_path "Pictures/wallpapers/pinterest-24769866696761917.jpg"

echo
echo "Install complete. Log out/in to i3 or run: i3-msg restart"
echo "If Polybar does not appear, run: ~/.config/polybar/launch.sh"
