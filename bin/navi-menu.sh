#!/usr/bin/env bash
# NAVI // system menu
set -euo pipefail

WOFI_STYLE="$HOME/.config/navi/wofi.css"
[ -f "$WOFI_STYLE" ] || WOFI_STYLE=""

choice=$(printf '%s\n' "SUSPEND" "REBOOT" "SHUTDOWN" "LOG OUT" \
    | wofi --title "NAVI // SYSTEM" --width 22 --height 4 \
        ${WOFI_STYLE:+--style "$WOFI_STYLE"})

case "$choice" in
    SUSPEND)  systemctl suspend ;;
    REBOOT)   systemctl reboot ;;
    SHUTDOWN) systemctl poweroff ;;
    "LOG OUT")
        if [ -n "${XDG_SESSION_ID:-}" ] && command -v loginctl >/dev/null 2>&1; then
            loginctl terminate-session "$XDG_SESSION_ID" 2>/dev/null || true
        fi
        pkill -x Hyprland 2>/dev/null || true
        ;;
esac
