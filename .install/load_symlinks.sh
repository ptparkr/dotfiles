#!/bin/bash
set -euo pipefail

# Accept the repo directory as the first argument, defaulting to ~/dotfiles.
REPO_DIR="${1:-$HOME/dotfiles}"

echo "Loading symbolic links from: $REPO_DIR"

# Helper: create a symlink, removing the target if it already exists.
link() {
    local src="$1"
    local dst="$2"

    if [[ -e "$dst" || -L "$dst" ]]; then
        rm -rf "$dst"
    fi
    ln -s "$src" "$dst"
    echo "  → $dst"
}

# btop
link "$REPO_DIR/btop" ~/.config/btop

# cava
link "$REPO_DIR/cava" ~/.config/cava

# dunst
link "$REPO_DIR/dunst" ~/.config/dunst

# fastfetch
link "$REPO_DIR/fastfetch" ~/.config/fastfetch

# hypr
link "$REPO_DIR/hypr" ~/.config/hypr

# kitty
link "$REPO_DIR/kitty" ~/.config/kitty

# neovim
link "$REPO_DIR/nvim" ~/.config/nvim

# rofi-wayland
link "$REPO_DIR/rofi" ~/.config/rofi

# tmux
link "$REPO_DIR/tmux" ~/.config/tmux

# waybar
link "$REPO_DIR/waybar" ~/.config/waybar

# starship
link "$REPO_DIR/starship.toml" ~/.config/starship.toml

# swappy
link "$REPO_DIR/swappy" ~/.config/swappy

# wlogout (yay package)
link "$REPO_DIR/wlogout" ~/.config/wlogout 2>/dev/null || echo "  ↷ wlogout not found (install via yay if needed)"

# waypaper
link "$REPO_DIR/waypaper" ~/.config/waypaper

# loading scripts
link "$REPO_DIR/scripts" ~/.config/scripts

# bash configs
link "$REPO_DIR/bashconfigs" ~/.config/bashconfigs

# yazi
link "$REPO_DIR/yazi" ~/.config/yazi

# Bat
link "$REPO_DIR/bat" ~/.config/bat

# Foot config
link "$REPO_DIR/foot" ~/.config/foot

# gammastep (bluelight filter)
link "$REPO_DIR/gammastep" ~/.config/gammastep

# .bashrc
if [ -f "$HOME/.bashrc" ]; then
    rm "$HOME/.bashrc"
    echo "  → Removed existing .bashrc"
fi
link "$REPO_DIR/.bashrc" ~/.bashrc

echo "Symlinks complete."
