# My Personal Dotfiles ( Arch Linux + Hyprland )

this is my fork of [niii-san/dotfiles](https://github.com/niii-san/dotfiles)

I'm trying to vibecode an custom installation script from the fork and use my previous arch configurations to make a custom installation script for archlinux and use it for my other machines.

---

## Installation

Run the installer from the dotfiles directory:

```bash
./install.sh
```

The script will:
1. Install Hyprland and desktop packages via `pacman`
2. Create symlinks from `~/dotfiles/*` to `~/.config/*`
3. Copy `wallpaper.png` to `~/wallpapers/wallpaper.png`

---

## GPU Drivers (Install Before Running `./install.sh`)

Hyprland requires graphics drivers to run. Install the appropriate driver **before** running the installer, then reboot.

### NVIDIA (proprietary)

```bash
sudo pacman -S nvidia-dkms nvidia-utils lib32-nvidia-utils
sudo mkinitcpio -P
```

Add to kernel boot parameters (`nvidia_drm.modeset=1`) in your bootloader config, then reboot.

### AMD (open source, built into kernel)

```bash
sudo pacman -S mesa lib32-mesa vulkan-radeon lib32-vulkan-radeon
```

No extra boot parameters needed — AMDGPU drivers are included in the Linux kernel.

### Intel (integrated)

```bash
sudo pacman -S mesa lib32-mesa vulkan-intel lib32-vulkan-intel
```

### Verify

After installing drivers and rebooting:

```bash
glxinfo | grep "OpenGL renderer"
# or
lspci -k | grep -A 3 -E "(VGA|3D)"
```

---

## Keyboard Shortcuts

The main modifier is the **SUPER** (Windows) key.

### System
| Shortcut | Action |
|----------|--------|
| `SUPER + O` | Power menu |
| `SUPER + SHIFT + M` | Exit Hyprland |
| `SUPER + SPACE` | Toggle Rofi launcher |
| `SUPER + SHIFT + B` | Toggle Waybar |

### Applications
| Shortcut | Action |
|----------|--------|
| `SUPER + E` | Terminal (Kitty) |
| `SUPER + Q` | File manager (Thunar) |
| `SUPER + M` | Browser (Helium) |
| `SUPER + SHIFT + C` | Neovim |
| `SUPER + N` | Audacious (music) |
| `SUPER + B` | Pavucontrol (audio) |
| `SUPER + SHIFT + O` | Obsidian |

### Window Management
| Shortcut | Action |
|----------|--------|
| `SUPER + C` | Close active window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + SHIFT + F` | Maximize window |
| `SUPER + T` | Toggle floating |
| `SUPER + SHIFT + T` | Toggle all windows floating |
| `SUPER + U` | Toggle split (pseudo) |
| `SUPER + H/J/K/L` | Move focus (vim-style) |
| `SUPER + Arrow keys` | Move focus |
| `SUPER + SHIFT + Arrow keys` | Resize active window |

### Workspaces
| Shortcut | Action |
|----------|--------|
| `SUPER + [0-9]` | Switch to workspace |
| `SUPER + SHIFT + [0-9]` | Move active window to workspace |
| `SUPER + S` | Toggle scratchpad workspace |
| `SUPER + mouse scroll` | Scroll through workspaces |

### Media & Volume
| Shortcut | Action |
|----------|--------|
| `SUPER + P` | Play / Pause media |
| `XF86AudioPlay` | Play / Pause |
| `XF86AudioStop` | Stop |
| `XF86AudioPrev / Next` | Previous / Next track |
| `XF86AudioRaiseVolume / LowerVolume` | ±5% volume |
| `XF86AudioMute` | Mute / Unmute |
| `XF86MonBrightnessUp / Down` | ±5% brightness |

### Wallpaper
| Shortcut | Action |
|----------|--------|
| `SUPER + W` | Change wallpaper |
| `SUPER + ALT + W` | Change wallpaper (random) |
| `SUPER + SHIFT + W` | Toggle wallpaper daemon |

### Screenshot
| Shortcut | Action |
|----------|--------|
| `SUPER + ALT + SHIFT + X` | Capture full screen |
| `SUPER + ALT + X` | Capture select area |

### Clipboard
| Shortcut | Action |
|----------|--------|
| `SUPER + V` | Clipboard menu (pick) |
| `SUPER + CTRL + V` | Clipboard menu (latest) |
| `SUPER + ALT + V` | Clipboard menu (delete) |
| `SUPER + SHIFT + V` | Clipboard menu (clear) |
