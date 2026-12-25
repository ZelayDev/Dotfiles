#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STOW_DIR="$DOTFILES/stow"

# ---------- 1. Каталоги в $HOME ----------
mkdir -p "$HOME"/{Projects,Pictures,Videos,Music,Downloads,Scripts,Notes,Documents,LocalSend}
mkdir -p "$HOME/.cache/hypr" "$HOME/.local/state/hypr"

# ---------- 2. Stow ----------
if ! command -v stow &>/dev/null; then
    echo "stow not installed — run install.sh first" >&2
    exit 1
fi

for pkg in "$STOW_DIR"/*/; do
    name="$(basename "$pkg")"
    echo "==> stowing $name"
    stow --restow --dir="$STOW_DIR" --target="$HOME" "$name"
done

# ---------- 3. SDDM ----------
if ! systemctl is-enabled sddm.service &>/dev/null; then
    sudo systemctl enable sddm.service
fi

echo "==> Update done."
