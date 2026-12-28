#!/bin/bash

layout=$(setxkbmap -query | grep layout | awk '{print $2}')

if [ "$layout" = "us" ]; then
	layout="pl"
	dunstify -a "Keyboard layout:" -r 9996 -t 1500 "Polish"
elif [ "$layout" = "pl" ]; then
	layout="us"
	dunstify -a "Keyboard layout:" -r 9996 -t 1500 "English (US)"
fi

setxkbmap -layout $layout
