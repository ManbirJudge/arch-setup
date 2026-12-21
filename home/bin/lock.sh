#!/bin/sh

flameshot full --path /tmp/lock-bg.png
magick /tmp/lock-bg.png -blur 0x10 /tmp/lock-bg.png
i3lock -i /tmp/lock-bg.png
rm /tmp/lock-bg.png
