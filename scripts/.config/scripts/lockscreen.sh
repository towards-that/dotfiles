#!/usr/bin/env bash

exec i3lock \
  --nofork \
  --image="$HOME/Pictures/Wallpapers/lockscreen-dark.jpg" \
  --fill \
  --clock \
  --time-str="%H:%M" \
  --date-str="%A, %B %d" \
  --time-font="JetBrainsMono Nerd Font" \
  --date-font="JetBrainsMono Nerd Font" \
  --time-size=110 \
  --date-size=26 \
  --time-color=ffffffff \
  --date-color=ffffffff \
  --time-pos="x+(w/2):y+(h/4)-25" \
  --date-pos="x+(w/2):y+(h/4)+45" \
  --time-align=0 \
  --date-align=0 \
  --radius=45 \
  --ring-width=3 \
  --inside-color=00000000 \
  --ring-color=ffffffff \
  --line-color=00000000 \
  --keyhl-color=ffffffff \
  --bshl-color=ffffffff \
  --ignore-empty-password \
  --show-failed-attempts
