#!/bin/bash

mute=$(pamixer --get-mute)
echo $mute
if $mute; then
	betterlockscreen -l & sleep 0.5; systemctl suspend
else
	mpc pause-if-playing
	pactl set-sink-mute 0 on
	betterlockscreen -l & sleep 0.5; systemctl suspend
	pactl set-sink-mute 0 off
fi
