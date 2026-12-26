#!/usr/bin/env bash
set -euo pipefail

WALLPAPER="${1:-}"
[[ -f "$WALLPAPER" ]] || { echo "Usage: set-wallpaper.sh <path>"; exit 1; }

# Сохранить путь
mkdir -p "$HOME/.local/state/hypr"
echo "$WALLPAPER" > "$HOME/.local/state/hypr/last_wallpaper"

# Применить
awww img "$WALLPAPER" --transition-type any --transition-duration 1
