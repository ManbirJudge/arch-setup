#!/bin/sh

current=$(powerprofilesctl get)

options=""

[ "$current" = "performance" ] && options="${options}● Performance\n" ||
    options="${options}  Performance\n"

[ "$current" = "balanced" ] && options="${options}● Balanced\n" ||
    options="${options}  Balanced\n"

[ "$current" = "power-saver" ] && options="${options}● Power Saver\n" ||
    options="${options}  Power Saver\n"

chosen=$(printf "%b" "$options" | \
    wofi --dmenu \
    --prompt "Power Profile" \
    --insensitive
)

case "$chosen" in
    *Performance)
        powerprofilesctl set performance
        ;;
    *Balanced)
        powerprofilesctl set balanced
        ;;
    *"Power Saver")
        powerprofilesctl set power-saver
        ;;
esac
