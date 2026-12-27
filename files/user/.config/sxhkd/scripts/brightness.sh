#!/bin/bash

brightnessctl set "$1"
brightness=$(brightnessctl -m | awk -F, '{gsub(/%/, "", $4); print $4}')
dunstify -a "Brightness:" -r 9990 -t 900 -h int:value:"$brightness" \
    "${brightness}"
