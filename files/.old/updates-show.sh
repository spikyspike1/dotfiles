#!/bin/bash

dunstify -a "Updates" -r 9992 -t 0 "Checking updates"
updates=$(checkupdates 2> /dev/null | wc -l )
if [ $updates != 0 ]; then
	if [ $updates -gt 1 ]; then
		dunstify -a "Updates" -r 9992 -t 3000 "$updates updates available."
	else
		dunstify -a "Updates" -r 9992 -t 3000 "$updates update available."
	fi
else
	dunstify -a "Updates" -r 9992 -t 3000 "Connection error."
fi
