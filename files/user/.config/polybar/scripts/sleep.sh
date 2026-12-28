#!/bin/bash

mute=$(pamixer --get-mute)

mpc pause-if-playing

dunstify -C 9990
dunstify -C 9991

if $mute; then
	betterlockscreen -l & sleep 0.5; systemctl suspend
else
	pactl set-sink-mute 0 on
	betterlockscreen -l & sleep 0.5; systemctl suspend
	pactl set-sink-mute 0 off
fi
