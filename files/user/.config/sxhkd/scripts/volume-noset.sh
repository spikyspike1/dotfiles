#!/bin/bash

volume=$(pamixer --get-volume)
mute=$(pamixer --get-mute)

if [ $mute == true ]; then
	dunstify -a "Volume:" -r 9991 -t 900 -h int:value:"$volume" \
		"${volume} (muted)"
	mpc pause-if-playing
else
	dunstify -a "Volume:" -r 9991 -t 900 -h int:value:"$volume" \
		"${volume}"
fi
