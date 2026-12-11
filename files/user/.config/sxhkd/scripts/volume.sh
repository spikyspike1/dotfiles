#!/bin/bash

pactl set-sink-volume 0 "$1"
volume=$(pamixer --get-volume)
if [ $volume -gt 100 ]; then
	pactl set-sink-volume 0 100%
fi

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
