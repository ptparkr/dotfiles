#!/bin/bash
# ==============================================================================
# niii-san dotfiles — Arch Linux + Hyprland GUI Installer
# ==============================================================================
# Usage:
#   git clone <this-repo> ~/dotfiles
#   cd ~/dotfiles
#   chmod +x install.sh
#   ./install.sh
#
# Assumes Arch Linux base is already installed and you are at the TUI.
# Installs Hyprland + GUI packages, applies dotfiles, copies the wallpaper,
# and enables essential services.
# ==============================================================================

set -euo pipefail

# --- Detect repo directory (where this script lives) -------------------------
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$REPO_DIR/.install"

echo ""
echo "╔═══════════════════════════════════════════════════════════════════════╗"
echo "║  niii-san dotfiles — Arch Linux + Hyprland GUI Installer            ║"
echo "╚═══════════════════════════════════════════════════════════════════════╝"
echo ""
echo "Repository detected at: $REPO_DIR"
echo ""

# --- Safety checks -----------------------------------------------------------
if [[ $EUID -eq 0 ]]; then
    echo "✖ ERROR: Do not run this script as root. Run as a normal user with sudo."
    exit 1
fi

if ! sudo -n true 2>/dev/null; then
    echo "✖ ERROR: This script requires sudo access. Run 'sudo -v' first, or ensure"
    echo "   your user can run sudo without a password for this session."
    exit 1
fi

# --- Confirm -----------------------------------------------------------------
read -rp "Proceed with installation? (y/N): " confirm
if [[ ! "${confirm,,}" =~ ^y$ ]]; then
    echo "Cancelled."
    exit 0
fi

# --- Step 1: System update ---------------------------------------------------
echo ""
echo "━━━ Step 1/6: Updating system packages ━━━"
sudo pacman -Syu --noconfirm

# --- Step 2: Install base packages -------------------------------------------
echo ""
echo "━━━ Step 2/6: Installing packages ━━━"
bash "$INSTALL_DIR/install_packages.sh"

# --- Step 3: AUR helper (yay) -----------------------------------------------
echo ""
echo "━━━ Step 3/6: Installing AUR helper (yay) ━━━"
if ! command -v yay &>/dev/null; then
    sudo pacman -S --needed --noconfirm git base-devel
    tmpdir="$(mktemp -d)"
    git clone https://aur.archlinux.org/yay.git "$tmpdir/yay"
    (cd "$tmpdir/yay" && makepkg -si --noconfirm)
    rm -rf "$tmpdir"
else
    echo "yay already installed, skipping."
fi

# --- Step 4: Apply dotfile symlinks ------------------------------------------
echo ""
echo "━━━ Step 4/6: Applying dotfile symlinks ━━━"
bash "$INSTALL_DIR/load_symlinks.sh" "$REPO_DIR"

# --- Step 5: Wallpaper -------------------------------------------------------
echo ""
echo "━━━ Step 5/6: Setting up wallpaper ━━━"
mkdir -p ~/wallpapers
cp "$REPO_DIR/wallpaper.png" ~/wallpapers/wallpaper.png

# --- Step 6: Enable system services ------------------------------------------
echo ""
echo "━━━ Step 6/6: Enabling system services ━━━"
sudo systemctl enable NetworkManager 2>/dev/null || echo "   → NetworkManager not found, skipping."
sudo systemctl enable bluetooth 2>/dev/null || echo "   → bluetooth not found, skipping."

# --- Done --------------------------------------------------------------------
echo ""
echo "╔═══════════════════════════════════════════════════════════════════════╗"
echo "║  Installation complete!                                              ║"
echo "╚═══════════════════════════════════════════════════════════════════════╝"
echo ""
echo "Next steps:"
echo "  1. Reboot, or start Hyprland with:  Hyprland"
echo "  2. Wallpaper is at: ~/wallpapers/wallpaper.png"
echo "  3. All configs are symlinked from: $REPO_DIR"
echo "  4. Keyboard shortcuts: see README.md"
echo ""
