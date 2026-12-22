#!/bin/bash

dunstify -a System -r 9992 -t 0 "Checking updates"
updates=$(checkupdates 2> /dev/null | wc -l )
dunstify -a System -r 9992 -t 3000 "$updates updates available."
