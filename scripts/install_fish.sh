#!/usr/bin/env bash
# scripts/install_fish.sh — install fisher and fish plugins

set -e

FISH="$(which fish)"

echo "  Installing fisher..."
"$FISH" -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher'

echo "  Installing fish plugins..."
"$FISH" -c '
  fisher install \
    PatrickF1/fzf.fish \
    jethrokuan/z \
    meaningful-ooo/sponge \
    nickeb96/puffer-fish \
    IlanCosman/tide@v6
'

echo "  Fish plugins installed."
echo "  Run 'tide configure' after opening a new fish shell."
