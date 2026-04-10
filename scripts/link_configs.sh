#!/usr/bin/env bash
# scripts/link_configs.sh — symlink tmux and fish configs into place

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

symlink() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "  Backing up existing $dst → $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -sf "$src" "$dst"
  echo "  Linked $dst"
}

symlink "$DOTFILES_DIR/config/tmux.conf"        "$HOME/.tmux.conf"
symlink "$DOTFILES_DIR/config/fish/config.fish" "$HOME/.config/fish/config.fish"
