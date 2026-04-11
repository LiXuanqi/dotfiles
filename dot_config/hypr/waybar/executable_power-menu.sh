#!/usr/bin/env bash

set -euo pipefail

actions=$'Lock\nSuspend\nLogout\nReboot\nShutdown'
choice="$(printf '%s\n' "$actions" | wofi --dmenu --prompt 'Power' --cache-file /dev/null --conf "$HOME/.config/hypr/wofi/config" --style "$HOME/.config/hypr/wofi/style.css")"

case "${choice:-}" in
  Lock)
    loginctl lock-session
    ;;
  Suspend)
    systemctl suspend
    ;;
  Logout)
    hyprctl dispatch exit
    ;;
  Reboot)
    systemctl reboot
    ;;
  Shutdown)
    systemctl poweroff
    ;;
  *)
    exit 0
    ;;
esac
