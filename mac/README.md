# VideoDodge for Mac (beta)

by Jacopo Romano, composer & sound designer · [jacoporomano.com](https://jacoporomano.com) · [Instagram](https://www.instagram.com/jacoporomano74/)

VideoDodge is free. If you'd like to support it, you can leave an optional tip here: https://paypal.me/jacoporomano74

On Mac, VideoDodge runs inside Hammerspoon, a free and open-source app. You don't need to set it up yourself: the installer does everything.

## Install (3 minutes)

1. Download **VideoDodge-Mac.zip** from https://github.com/jacoporomano74/VideoDodge/releases/latest and double-click it to unzip it.
2. Double-click **install.command**.
3. If macOS says it can't be opened, go to **System Settings**, then **Privacy & Security**, scroll down and click **Open Anyway**. This happens because the file isn't signed by Apple. It's safe, and all the code is public on this page.
4. A Terminal window opens. Type Y and press Enter for both questions (install Hammerspoon, start at login). If Hammerspoon is already installed, you'll only get the second one. Your Mac may ask for your password.
5. Last step, only the first time: the Accessibility settings open. Turn on **Hammerspoon**.
6. Click the Hammerspoon icon in the menu bar at the top of the screen, then **Reload Config**. You should see "VideoDodge is running".

## How to use it

1. Open a video in Cubase.
2. Move your mouse near the Video Player: it jumps to the opposite corner.
3. Hold Cmd to keep it still, so you can move it, resize it or close it.
4. If you click on the video window, it stays still until you click back into Cubase.
5. Press Ctrl+Option+Cmd+D to turn VideoDodge on or off.

## Uninstall

1. Double-click **uninstall.command** (it's in the same folder as the installer).
2. Hammerspoon stays installed. If you don't need it anymore, drag it from Applications to the Trash.

## Troubleshooting

Nothing happens
- Hammerspoon needs permission to move windows. Go to System Settings, then Privacy & Security, then Accessibility, and make sure Hammerspoon is turned on. Then click the Hammerspoon icon and **Reload Config**.
- If Hammerspoon is already turned on but it still doesn't work (or works only sometimes): select Hammerspoon in the Accessibility list and remove it with the **−** button, then add it again with **+** (from Applications) and turn it on. Quit Hammerspoon and open it again.
- VideoDodge shows a warning and opens these settings automatically when the permission is missing.

install.command won't open
- Open the Terminal app. Type bash followed by a space, drag **install.command** into the Terminal window, then press Enter.

The video doesn't move
- VideoDodge looks for a window called exactly "Video Player". If your Cubase is in another language, the window may have a different name. Change titlePattern in the settings (see below).

The on/off shortcut doesn't work
- Another app may already use Ctrl+Option+Cmd+D. Change toggleMods and toggleKey in the settings (see below).

## Settings

1. In Finder, click Go in the menu bar, then Go to Folder, and type ~/.hammerspoon
2. Open **VideoDodge.lua** with TextEdit.
3. At the top you'll find:
   - margin: how close the mouse can get before the window moves (in pixels).
   - edgePad: how far from the screen edges the window lands (in pixels).
   - holdKey: the key that keeps the window still: "cmd", "alt", "ctrl" or "shift".
   - titlePattern: the name of the video window. Change Video Player to the exact name your Cubase uses.
   - toggleMods and toggleKey: the on/off shortcut.
4. Save the file, then click the Hammerspoon icon in the menu bar and **Reload Config**.
