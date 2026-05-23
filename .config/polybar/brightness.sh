#!/usr/bin/env bash

get() {
  brightnessctl -m 2>/dev/null | awk -F, '{gsub(/%/,"",$4); print $4}'
}

case "$1" in
  up)
    brightnessctl set +5% >/dev/null
    ;;
  down)
    brightnessctl set 5%- >/dev/null
    ;;
  max)
    brightnessctl set 100% >/dev/null
    ;;
  min)
    brightnessctl set 5% >/dev/null
    ;;
esac

pct=$(get)
if [[ -z "$pct" ]]; then
  echo "󰃞 ?"
elif (( pct <= 25 )); then
  echo "󰃞 ${pct}%"
elif (( pct <= 55 )); then
  echo "󰃝 ${pct}%"
else
  echo "󰃠 ${pct}%"
fi
