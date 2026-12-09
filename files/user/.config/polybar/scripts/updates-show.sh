#!/bin/bash

dunstify -a System -r 9993 "Checking for updates"
updates=$(checkupdates 2> /dev/null | wc -l )
dunstify -a System -r 9993 -t 3000 "$updates updates available."
