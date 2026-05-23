#!/usr/bin/env bash

profiles=(power-saver balanced performance)

current() {
  powerprofilesctl get 2>/dev/null || echo balanced
}

case "$1" in
  --next)
    cur="$(current)"
    case "$cur" in
      power-saver) next=balanced ;;
      balanced) next=performance ;;
      performance) next=power-saver ;;
      *) next=balanced ;;
    esac
    powerprofilesctl set "$next" 2>/dev/null
    ;;
  --set)
    powerprofilesctl set "$2" 2>/dev/null
    ;;
esac

cur="$(current)"
case "$cur" in
  power-saver) echo " power-saver" ;;
  balanced) echo " balanced" ;;
  performance) echo " performance" ;;
  *) echo " $cur" ;;
esac
