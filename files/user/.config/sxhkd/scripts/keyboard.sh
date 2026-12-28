#!/bin/bash

layout=$(setxkbmap -query | grep layout | awk '{print $2}')

if [ "$layout" = "us" ]; then
	layout="pl"
	dunstify -a "System" -r 9996 -t 1500 "Keyboard layout:" "Polish"
elif [ "$layout" = "pl" ]; then
	layout="us"
	dunstify -a "System" -r 9996 -t 1500 "Keyboard layout:" "English (US)"
fi

setxkbmap -layout $layout
