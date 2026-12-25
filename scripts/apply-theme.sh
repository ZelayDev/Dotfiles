#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES="$(cd "$SCRIPT_DIR/.." && pwd)"
THEME_DIR="$DOTFILES/theme"
PALETTE="${1:-green}"
PALETTE_FILE="$THEME_DIR/palettes/$PALETTE.json"

[[ -f "$PALETTE_FILE" ]] || { echo "No such palette: $PALETTE"; exit 1; }

get() { jq -r ".\"$1\"" "$PALETTE_FILE"; }

BG=$(get bg); SURFACE=$(get surface); PANEL=$(get panel)
BORDER=$(get border); MUTED=$(get muted)
ACCENT=$(get accent); ACCENT_BRIGHT=$(get accent-bright)
TEXT=$(get text); SUCCESS=$(get success)
WARNING=$(get warning); ERROR=$(get error)

render() {
    local tmpl="$1" out="$2"
    sed -e "s|{{bg}}|$BG|g" \
        -e "s|{{surface}}|$SURFACE|g" \
        -e "s|{{panel}}|$PANEL|g" \
        -e "s|{{border}}|$BORDER|g" \
        -e "s|{{muted}}|$MUTED|g" \
        -e "s|{{accent}}|$ACCENT|g" \
        -e "s|{{accent-bright}}|$ACCENT_BRIGHT|g" \
        -e "s|{{text}}|$TEXT|g" \
        -e "s|{{success}}|$SUCCESS|g" \
        -e "s|{{warning}}|$WARNING|g" \
        -e "s|{{error}}|$ERROR|g" \
        "$tmpl" > "$out"
}

# kitty
render "$THEME_DIR/templates/kitty-theme.tmpl" \
       "$DOTFILES/stow/kitty/.config/kitty/colors-theme.conf"

# swaync
render "$THEME_DIR/templates/swaync.css.tmpl" \
       "$DOTFILES/stow/swaync/.config/swaync/style.css"

echo "Theme '$PALETTE' applied. Run ./update.sh to relink."

pkill swaync 2>/dev/null || true
setsid swaync >/dev/null 2>&1 &
