#!/usr/bin/env bash

if command -v wiremix >/dev/null; then
  exec alacritty -e wiremix
elif command -v pulsemixer >/dev/null; then
  exec alacritty -e pulsemixer
else
  exec alacritty -e alsamixer
fi
