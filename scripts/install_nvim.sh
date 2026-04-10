#!/usr/bin/env bash
# scripts/install_nvim.sh — clone neovim config and link custom.lua

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ -d "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ]; then
  echo "  Backing up existing nvim config → ~/.config/nvim.bak"
  mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak"
fi

if [ ! -d "$HOME/.config/nvim" ]; then
  echo "  Cloning ntk148v/neovim-config..."
  git clone https://github.com/ntk148v/neovim-config.git "$HOME/.config/nvim"
else
  echo "  nvim config already present, pulling latest..."
  git -C "$HOME/.config/nvim" pull
fi

# Link our custom.lua into the nvim config
mkdir -p "$HOME/.config/nvim/lua"
ln -sf "$DOTFILES_DIR/config/nvim/custom.lua" "$HOME/.config/nvim/lua/custom.lua"
echo "  Linked custom.lua"

echo "  Done. Open nvim to let lazy.nvim install plugins."
