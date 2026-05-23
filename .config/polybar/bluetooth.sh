#!/usr/bin/env bash

powered() { bluetoothctl show 2>/dev/null | awk -F': ' '/Powered/ {print $2; exit}'; }
connected_devices() { bluetoothctl devices Connected 2>/dev/null | sed 's/^Device [^ ]* //' | paste -sd ', ' -; }

label() {
  p=$(powered)
  devs=$(connected_devices)
  if [[ "$p" != "yes" ]]; then
    echo "󰂲 off"
  elif [[ -n "$devs" ]]; then
    echo "󰂱 ${devs:0:10}"
  else
    echo "󰂯 on"
  fi
}

menu() {
  p=$(powered)
  choice=$(printf '󰂯  Toggle Bluetooth (%s)\n󰑓  Scan 15s\n󰂱  Bluetooth manager\n  bluetoothctl\n' "${p:-unknown}" | rofi -dmenu -p 'Bluetooth' -theme ~/.config/rofi/everforest.rasi)
  case "$choice" in
    󰂯*) [[ "$p" == yes ]] && bluetoothctl power off || bluetoothctl power on ;;
    󰑓*) bluetoothctl power on >/dev/null 2>&1; timeout 15 bluetoothctl scan on >/tmp/polybar-bluetooth-scan.log 2>&1 & ;;
    󰂱*) if command -v blueman-manager >/dev/null; then blueman-manager & else alacritty -e bluetoothctl & fi ;;
    *) alacritty -e bluetoothctl & ;;
  esac
}

case "$1" in
  menu) menu ;;
  *) label ;;
esac
