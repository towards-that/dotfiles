#!/usr/bin/env bash

set -euo pipefail

WALLPAPER="$HOME/Pictures/Wallpapers/lockscreen-dark.jpg"
PAUSED_DUNST=0

# Avoid stacking i3lock processes if both xss-lock and idle-manager trigger.
if pgrep -x i3lock >/dev/null 2>&1; then
    exit 0
fi

cleanup() {
    if [[ "$PAUSED_DUNST" -eq 1 ]] && command -v dunstctl >/dev/null 2>&1; then
        dunstctl set-paused false >/dev/null 2>&1 || true
    fi
}
trap cleanup EXIT

# Pause notifications while the screen is locked, preserving a manual pause.
if command -v dunstctl >/dev/null 2>&1; then
    was_paused="$(dunstctl is-paused 2>/dev/null || echo false)"
    if [[ "$was_paused" != "true" ]]; then
        dunstctl set-paused true >/dev/null 2>&1 || true
        PAUSED_DUNST=1
    fi
fi

lock_args=(
    --nofork
    --clock
    --time-str="%H:%M"
    --date-str="%A, %B %d"
    --time-font="JetBrainsMono Nerd Font"
    --date-font="JetBrainsMono Nerd Font"
    --time-size=110
    --date-size=26
    --time-color=ffffffff
    --date-color=ffffffff
    --time-pos="x+(w/2):y+(h/4)-25"
    --date-pos="x+(w/2):y+(h/4)+45"
    --time-align=0
    --date-align=0
    --radius=45
    --ring-width=3
    --inside-color=00000000
    --ring-color=ffffffff
    --line-color=00000000
    --keyhl-color=ffffffff
    --bshl-color=ffffffff
    --show-failed-attempts
)

if [[ -f "$WALLPAPER" ]]; then
    lock_args+=(--image="$WALLPAPER" --fill)
else
    lock_args+=(--color=1e1e2e)
fi

i3lock "${lock_args[@]}"
