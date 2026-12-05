#!/bin/bash
# =====================================================================
#  VideoDodge installer for macOS
#  - installs Hammerspoon if missing (free, open source)
#  - copies VideoDodge.lua into ~/.hammerspoon
#  - enables it in init.lua (and optionally at login)
#  - restarts Hammerspoon and opens the Accessibility settings
# =====================================================================

DIR="$(cd "$(dirname "$0")" && pwd)"
HS_APP="/Applications/Hammerspoon.app"
HS_DIR="$HOME/.hammerspoon"
INIT="$HS_DIR/init.lua"
MARK="-- added by VideoDodge"

clear
echo "==============================="
echo "   VideoDodge installer (Mac)"
echo "==============================="
echo

# --- 1. Hammerspoon ---------------------------------------------------
if [ ! -d "$HS_APP" ]; then
  echo "VideoDodge runs inside Hammerspoon (free, open source), which is not installed yet."
  read -r -p "Download and install Hammerspoon now? [Y/n] " ans
  if [[ "$ans" =~ ^[Nn] ]]; then
    echo "Please install it from https://www.hammerspoon.org and run this installer again."
    open "https://www.hammerspoon.org"
    read -r -p "Press Enter to close..."
    exit 1
  fi

  echo "Downloading Hammerspoon..."
  URL=$(curl -fsSL https://api.github.com/repos/Hammerspoon/hammerspoon/releases/latest \
        | grep -o '"browser_download_url": *"[^"]*\.zip"' | head -1 \
        | sed 's/.*"\(https[^"]*\)"/\1/')
  if [ -z "$URL" ]; then
    echo "Could not find the download automatically."
    echo "Please install Hammerspoon from https://www.hammerspoon.org and run this installer again."
    open "https://www.hammerspoon.org"
    read -r -p "Press Enter to close..."
    exit 1
  fi

  TMP=$(mktemp -d)
  if ! curl -fL --progress-bar "$URL" -o "$TMP/hs.zip"; then
    echo "Download failed. Check your internet connection and try again."
    read -r -p "Press Enter to close..."
    exit 1
  fi
  ditto -x -k "$TMP/hs.zip" "$TMP"
  if ! mv "$TMP/Hammerspoon.app" /Applications/ 2>/dev/null; then
    echo "Your Mac password is needed to copy Hammerspoon into Applications:"
    sudo mv "$TMP/Hammerspoon.app" /Applications/
  fi
  rm -rf "$TMP"
  echo "Hammerspoon installed."
else
  echo "Hammerspoon is already installed."
fi
echo

# --- 2. Copy VideoDodge ------------------------------------------------
mkdir -p "$HS_DIR"
cp "$DIR/VideoDodge.lua" "$HS_DIR/VideoDodge.lua"
touch "$INIT"
if ! grep -q 'require("VideoDodge")' "$INIT"; then
  printf '\nrequire("VideoDodge") %s\n' "$MARK" >> "$INIT"
fi
echo "VideoDodge copied to $HS_DIR"
echo

# --- 3. Start at login --------------------------------------------------
read -r -p "Start VideoDodge automatically when you log in? [Y/n] " ans
if [[ ! "$ans" =~ ^[Nn] ]]; then
  if ! grep -q 'hs.autoLaunch(true)' "$INIT"; then
    printf 'hs.autoLaunch(true) %s\n' "$MARK" >> "$INIT"
  fi
  echo "OK, it will start at login."
fi
echo

# --- 4. Restart Hammerspoon --------------------------------------------
osascript -e 'tell application "Hammerspoon" to quit' >/dev/null 2>&1
sleep 1
open -a Hammerspoon

# --- 5. Accessibility permission ----------------------------------------
echo "LAST STEP (only the first time):"
echo "macOS needs you to allow Hammerspoon to move windows."
echo "  1. In the window that opens now, turn ON 'Hammerspoon' under Accessibility."
echo "  2. Click the Hammerspoon icon in the menu bar -> Reload Config."
echo "  3. You should see 'VideoDodge is running'. Open a video in Cubase and try it!"
echo
sleep 2
open "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"
read -r -p "Press Enter to close this window..."
