#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# ---------- 1. Reflector & mirrors ----------

sudo -v
while true; do sudo -n true; sleep 50; kill -0 "$$" || exit; done 2>/dev/null &

sudo pacman -S --needed --noconfirm reflector
sudo reflector --latest 20 --sort rate --save /etc/pacman.d/mirrorlist
sudo pacman -Syy

# ---------- 2. Base ----------

sudo pacman -S --needed --noconfirm base-devel git hyprland sddm jq

# ---------- 3. Paru ----------

if ! command -v paru &>/dev/null; then
    cd /tmp
    rm -rf paru
    git clone https://aur.archlinux.org/paru.git
    cd paru
    makepkg -si --noconfirm
    cd ~
fi

paru -Syu --noconfirm

# ---------- 4. Packages ----------

sudo pacman -S --needed --noconfirm \
    kitty firefox libreoffice-fresh qbittorrent betterbird obsidian kolourpaint telegram-desktop cliphist \
    zsh zsh-autosuggestions zsh-syntax-highlighting zsh-completions zsh-theme-powerlevel10k \
    nvidia-primve \
    lazygit yazi pastel tree btop fastfetch flatpak \
    stow github-cli swaync libnotify wl-clipboard wtype translate-shell \
    ttf-jetbrains-mono-nerd inter-font

paru -S --needed --noconfirm localsend-bin quickshell-git awww

# ---------- 5. Apply dotfiles ----------

bash "$DOTFILES/update.sh"

echo "==> Install done. Re-login or reboot."
