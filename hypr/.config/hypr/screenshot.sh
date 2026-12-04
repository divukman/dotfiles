#!/usr/bin/env bash
# Region screenshot: select an area, save it, copy to clipboard, and notify.
# Used by the SUPER+SHIFT+S keybind in hyprland.lua (replacement for hyprshot,
# which isn't packaged in Debian forky). Needs: grim, slurp, wl-clipboard.
set -euo pipefail

dir="${XDG_SCREENSHOTS_DIR:-$HOME/Pictures/Screenshots}"
mkdir -p "$dir"
file="$dir/screenshot-$(date +%Y%m%d-%H%M%S).png"

# slurp exits non-zero if the selection is cancelled (Esc) -> abort quietly.
geom="$(slurp)" || exit 0

grim -g "$geom" "$file"
wl-copy < "$file"
notify-send "Screenshot" "Saved to $file and copied to clipboard" -i "$file" 2>/dev/null || true
