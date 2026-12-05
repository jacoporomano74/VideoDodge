#!/bin/bash
# VideoDodge uninstaller for macOS
# Removes VideoDodge from Hammerspoon. Hammerspoon itself stays installed.

HS_DIR="$HOME/.hammerspoon"
INIT="$HS_DIR/init.lua"

rm -f "$HS_DIR/VideoDodge.lua"
if [ -f "$INIT" ]; then
  sed -i '' '/-- added by VideoDodge/d' "$INIT"
fi

osascript -e 'tell application "Hammerspoon" to quit' >/dev/null 2>&1
sleep 1
open -a Hammerspoon >/dev/null 2>&1

echo "VideoDodge has been removed."
echo "Hammerspoon is still installed: you can delete it from Applications if you don't need it."
read -r -p "Press Enter to close..."
