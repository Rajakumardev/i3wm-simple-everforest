#!/usr/bin/env bash

# Robust Polybar launcher for i3
pkill -x polybar 2>/dev/null || true
sleep 0.5

if command -v xrandr >/dev/null; then
  xrandr --query | awk '/ connected/ {print $1}' | while read -r monitor; do
    MONITOR="$monitor" polybar --reload everforest -c "$HOME/.config/polybar/config.ini" >>"/tmp/polybar-$monitor.log" 2>&1 &
  done
else
  polybar --reload everforest -c "$HOME/.config/polybar/config.ini" >>/tmp/polybar-everforest.log 2>&1 &
fi
