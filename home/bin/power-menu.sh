#!/bin/sh

options="\
Lock\000icon\037system-lock-screen\n\
Sleep\000icon\037system-suspend\n\
Logout\000icon\037system-log-out\n\
Restart\000icon\037system-reboot\n\
Shutdown\000icon\037system-shutdown\n\
"

chosen=$(printf "%b" "$options" | \
    rofi -dmenu -theme ~/.local/share/themes/my-theme/rofi/theme.rasi -show-icons -i -p "Power"
)

case "$chosen" in
    Lock)
        ~/bin/lock.sh
        ;;
    Sleep)
        systemctl suspend
        ;;
    Logout)
        loginctl terminate-session "$XDG_SESSION_ID"
        ;;
    Restart)
        systemctl reboot
        ;;
    Shutdown)
        confirm=$(printf "No\nYes" | rofi -dmenu -theme ~/.local/share/themes/my-theme/rofi/theme.rasi -p "Shutdown?")
        [ "$confirm" = "Yes" ] && systemctl poweroff
        ;;
esac
