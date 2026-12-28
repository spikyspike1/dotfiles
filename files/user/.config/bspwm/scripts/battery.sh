#!/bin/bash

prev=-1

while true; do
    level=$(cat /sys/class/power_supply/BAT0/capacity)
    if [ "$level" -ne "$prev" ]; then
        if [ "$level" -le 10 ]; then
        	dunstify -i battery-level-0-symbolic -a "Battery low" -u critical "Battery is at $level%! Plug in the charger."
	fi
        prev=$level
    fi
    sleep 15
done
