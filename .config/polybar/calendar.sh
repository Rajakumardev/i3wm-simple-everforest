#!/usr/bin/env bash

month=$(date '+%B %Y')
body=$(cal -m | sed 's/^/  /')
printf '%s\n\n%s' "$month" "$body" | rofi -dmenu -p '󰃭 Calendar' -theme ~/.config/rofi/everforest.rasi >/dev/null
