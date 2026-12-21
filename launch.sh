#!/bin/bash

killall -q polybar

while pgrep -u "$SUID" -x polybar >/dev/null; do
  sleep 1
done

for m in $(polybar --list-monitors | cut -d":" -f1); do
  MONITOR="$m" polybar --reload main \
  >"/tmp/polybar-$m.log" 2>&1 & disown
done

