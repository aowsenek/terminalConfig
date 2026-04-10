#!/usr/bin/env bash
# install.sh — full terminal setup: fish + tmux + neovim
# Run with: bash install.sh

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Starting terminal setup..."

# ── Homebrew ─────────────────────────────────────────────────────────────────
if ! command -v brew &>/dev/null; then
  echo "==> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# ── Core packages ─────────────────────────────────────────────────────────────
echo "==> Installing packages..."
brew install neovim git ripgrep fd fish tmux fzf bat eza node go

# ── Fish as default shell ─────────────────────────────────────────────────────
FISH_PATH="$(which fish)"
if ! grep -q "$FISH_PATH" /etc/shells; then
  echo "==> Adding fish to /etc/shells..."
  echo "$FISH_PATH" | sudo tee -a /etc/shells
fi
if [ "$SHELL" != "$FISH_PATH" ]; then
  echo "==> Setting fish as default shell..."
  chsh -s "$FISH_PATH"
fi

# ── tpm ───────────────────────────────────────────────────────────────────────
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  echo "==> Installing tpm..."
  git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi

# ── Configs ───────────────────────────────────────────────────────────────────
echo "==> Linking configs..."
bash "$DOTFILES_DIR/scripts/link_configs.sh"

# ── Neovim ────────────────────────────────────────────────────────────────────
echo "==> Installing neovim config..."
bash "$DOTFILES_DIR/scripts/install_nvim.sh"

# ── Fish plugins ──────────────────────────────────────────────────────────────
echo "==> Installing fish plugins..."
bash "$DOTFILES_DIR/scripts/install_fish.sh"

# ── tmux plugins ─────────────────────────────────────────────────────────────
echo "==> Installing tmux plugins..."
~/.tmux/plugins/tpm/bin/install_plugins

echo ""
echo "✓ Done! Open a new terminal to start using fish."
echo "  Run 'tide configure' to set up your prompt."
echo "  Open nvim once to let lazy.nvim finish plugin installation."
