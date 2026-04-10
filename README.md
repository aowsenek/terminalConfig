# dotfiles

Terminal setup: fish + tmux + neovim (ntk148v/neovim-config).

## Prerequisites

- macOS with Xcode command line tools: `xcode-select --install`
- A [Nerd Font](https://www.nerdfonts.com/font-downloads) installed and set in your terminal (JetBrainsMono recommended)

## Install

```bash
git clone https://github.com/aowsenek/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

Then:
1. Open a new terminal — you'll be in fish
2. Run `tide configure` to set up your prompt
3. Open `nvim` and wait for lazy.nvim to finish installing plugins

## What it sets up

- **Homebrew** — installs if missing
- **Fish** — set as default shell, fisher + plugins (fzf, z, tide, sponge, puffer-fish)
- **Tmux** — mouse scrollback, fish shell, vim-style panes, tpm plugins
- **Neovim** — clones ntk148v/neovim-config, links custom.lua with k8s yaml LSP + vim-tmux-navigator

## Structure

```
dotfiles/
├── install.sh                  # entry point
├── scripts/
│   ├── link_configs.sh         # symlinks configs into place
│   ├── install_nvim.sh         # clones nvim config, links custom.lua
│   └── install_fish.sh         # installs fisher + plugins
└── config/
    ├── tmux.conf
    ├── fish/
    │   └── config.fish
    └── nvim/
        └── custom.lua
```

## Updating

```bash
cd ~/dotfiles
git pull
bash install.sh   # safe to re-run, backs up before overwriting
```

To update the neovim config itself:

```bash
git -C ~/.config/nvim pull
```

## Key bindings

| Keys | Action |
|------|--------|
| `Ctrl+a` | tmux prefix |
| `Ctrl+a \|` | vertical split |
| `Ctrl+a -` | horizontal split |
| `Ctrl+hjkl` | move between tmux panes and nvim splits |
| `Ctrl+R` | fuzzy history search (fish) |
| `Space ff` | find file (nvim) |
| `Space fg` | grep project (nvim) |
| `Space e` | file explorer (nvim) |
