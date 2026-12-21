#!/bin/sh

xinput set-prop "ASUF1415:00 2808:0224 Touchpad" "libinput Natural Scrolling Enabled" 1
xinput set-prop "ASUF1415:00 2808:0224 Touchpad" "libinput Tapping Enabled" 1
xinput set-prop "ASUF1415:00 2808:0224 Touchpad" "libinput Scrolling Pixel Distance" 32

xrdb -merge ~/.Xresources
xsetroot -cursor_name left_ptr &

exec openbox-session
# exec wmii -r ~/.config/wmii/wmiirc
