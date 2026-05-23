#!/usr/bin/env bash

case "$1" in
  power)
    profile=$(powerprofilesctl get 2>/dev/null || echo unknown)
    notify-send "Power profile" "Current: $profile\nLeft click: cycle\nRight click: balanced\nScroll up/down: performance/power-saver" -t 5000
    ;;
  battery)
    bat=${BATTERY:-BAT1}
    status=$(cat /sys/class/power_supply/$bat/status 2>/dev/null || echo unknown)
    cap=$(cat /sys/class/power_supply/$bat/capacity 2>/dev/null || echo unknown)
    notify-send "Battery" "$cap% — $status\nLow warning below 20%" -t 5000
    ;;
  cpu)
    load=$(cut -d' ' -f1-3 /proc/loadavg)
    top=$(ps -eo comm,%cpu --sort=-%cpu | awk 'NR>1 {print; exit}')
    notify-send "CPU" "Load: $load\nTop: $top" -t 5000
    ;;
  memory)
    notify-send "Memory" "$(free -h | awk '/Mem:/ {print "Used: "$3" / "$2"\nAvailable: "$7}')" -t 5000
    ;;
  filesystem)
    notify-send "Disk /" "$(df -h / | awk 'NR==2 {print "Used: "$3" / "$2" ("$5")\nFree: "$4}')" -t 5000
    ;;
  volume)
    sink=$(pactl get-default-sink 2>/dev/null)
    vol=$(pactl get-sink-volume @DEFAULT_SINK@ 2>/dev/null | awk -F'/' 'NR==1 {gsub(/ /,"",$2); print $2}')
    mute=$(pactl get-sink-mute @DEFAULT_SINK@ 2>/dev/null | awk '{print $2}')
    notify-send "Volume" "Volume: ${vol:-unknown}\nMuted: ${mute:-unknown}\nSink: ${sink:-unknown}" -t 5000
    ;;
  date)
    notify-send "Date / Time" "$(date '+%A, %d %B %Y\n%H:%M:%S %Z')" -t 5000
    ;;
  i3)
    notify-send "i3 workspaces" "Left click workspace number to switch.\nSuper+Shift+number moves focused window." -t 5000
    ;;
  title)
    notify-send "Focused window" "$(xdotool getwindowfocus getwindowname 2>/dev/null || echo 'No focused window')" -t 5000
    ;;
  *)
    notify-send "Polybar" "No tooltip configured." -t 3000
    ;;
esac
