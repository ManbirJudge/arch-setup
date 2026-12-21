#!/bin/bash

awww img "$(find ~/Pictures/Wallpapers -type f | shuf -n 1)" --transition-type wipe --transition-step 255 --transition-fps 60
