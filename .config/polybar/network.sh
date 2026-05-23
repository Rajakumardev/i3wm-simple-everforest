#!/usr/bin/env bash

wifi_dev() { nmcli -t -f DEVICE,TYPE dev | awk -F: '$2=="wifi" {print $1; exit}'; }
wifi_conn() { nmcli -t -f TYPE,STATE,CONNECTION dev status | awk -F: '$1=="wifi" && $2=="connected" {print $3; exit}'; }

label() {
  radio=$(nmcli radio wifi 2>/dev/null)
  conn=$(wifi_conn)
  if [[ "$radio" != "enabled" ]]; then
    echo "󰤭 off"
  elif [[ -n "$conn" ]]; then
    echo "󰤨 ${conn:0:12}"
  else
    echo "󰤮 none"
  fi
}

menu() {
  dev=$(wifi_dev)
  conn=$(wifi_conn)
  radio=$(nmcli radio wifi 2>/dev/null)
  choice=$(printf '󰤨  Toggle Wi-Fi (%s)\n󰑓  Rescan\n󰖟  Open nmtui\n󰤭  Disconnect %s\n' "$radio" "${conn:-Wi-Fi}" | rofi -dmenu -p 'Network' -theme ~/.config/rofi/everforest.rasi)
  case "$choice" in
    󰤨*) [[ "$radio" == enabled ]] && nmcli radio wifi off || nmcli radio wifi on ;;
    󰑓*) [[ -n "$dev" ]] && nmcli dev wifi rescan ifname "$dev" || nmcli dev wifi rescan ;;
    󰖟*) alacritty -e nmtui & ;;
    󰤭*) [[ -n "$dev" ]] && nmcli dev disconnect "$dev" ;;
  esac
}

case "$1" in
  menu) menu ;;
  *) label ;;
esac
