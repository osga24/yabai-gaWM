#!/bin/sh
# Restart yabai when its service is loaded but the socket stopped answering (e.g. /tmp was cleaned).
# A service stopped with `yabai --stop-service` is not loaded and is left alone.
YABAI=/opt/homebrew/bin/yabai
launchctl print "gui/$(id -u)/com.asmvik.yabai" >/dev/null 2>&1 || exit 0
"$YABAI" -m query --spaces --space >/dev/null 2>&1 && exit 0
# Give a yabai that is still starting up a moment before deciding it is stuck.
sleep 3
"$YABAI" -m query --spaces --space >/dev/null 2>&1 && exit 0
printf '%s restarting yabai: socket not responding\n' "$(date '+%F %T')" >> "$HOME/Library/Logs/yabai-watchdog.log"
exec "$YABAI" --restart-service
