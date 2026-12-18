#!/bin/bash
set -euo pipefail

echo "Installing packages via pacman..."

# Official repository packages
packages=(
    hyprland hypridle hyprlock
    thunar gvfs thunar-archive-plugin thunar-media-tags-plugin
    btop dunst fastfetch kitty neovim rofi-wayland tmux waybar starship yazi cava
    pavucontrol tumbler ffmpegthumbnailer grim slurp swappy imagemagick
    networkmanager bluez bluez-utils bluetooth
    pipewire pipewire-alsa pipewire-pulse pipewire-jack wireplumber
    git base-devel
)

sudo pacman -S --needed --noconfirm "${packages[@]}"

# AUR packages (installed via yay after yay is set up by the main installer)
aur_packages=(
    waypaper
    wlogout
)

if command -v yay &>/dev/null && [ ${#aur_packages[@]} -gt 0 ]; then
    echo "Installing AUR packages..."
    yay -S --needed --noconfirm "${aur_packages[@]}"
fi

echo "Packages installed!!"
