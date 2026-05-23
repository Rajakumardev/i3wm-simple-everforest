#!/usr/bin/env bash

choice=$(printf '⏻  Shutdown\n󰜉  Reboot\n󰍃  Logout\n󰒲  Suspend\n  Lock\n󰜺  Cancel\n' | rofi -dmenu -p 'Power' -theme ~/.config/rofi/everforest.rasi)

case "$choice" in
  '⏻  Shutdown') systemctl poweroff ;;
  '󰜉  Reboot') systemctl reboot ;;
  '󰍃  Logout') i3-msg exit ;;
  '󰒲  Suspend') systemctl suspend ;;
  '  Lock') i3lock ;;
esac
