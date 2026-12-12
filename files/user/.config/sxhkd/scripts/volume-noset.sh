#!/bin/bash

volume=$(pamixer --get-volume)
mute=$(pamixer --get-mute)

if [ $mute == true ]; then
	dunstify -a "System" -r 9993 -t 900 -h int:value:"$volume" \
		"Current volume:" "${volume} (muted)"
	mpc pause-if-playing
else
	dunstify -a "System" -r 9993 -t 900 -h int:value:"$volume" \
		"Current volume:" "${volume}"
fi
