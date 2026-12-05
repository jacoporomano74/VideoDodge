# VideoDodge for Windows

by Jacopo Romano, composer & sound designer · [jacoporomano.com](https://jacoporomano.com) · [Instagram](https://www.instagram.com/jacoporomano74/)

VideoDodge is free. If you'd like to support it, you can leave an optional tip here: https://paypal.me/jacoporomano74

## Install (2 minutes)

1. Download **VideoDodge-Windows.zip** from https://github.com/jacoporomano74/VideoDodge/releases/latest and unzip it.
2. Move **VideoDodge.exe** to a folder where it will stay, for example C:\Users\YourName\VideoDodge. Don't leave it in Downloads: if you move or delete it later, it won't start with Windows anymore.
3. Double-click **VideoDodge.exe**.
4. If you see "Windows protected your PC", click **More info**, then **Run anyway**. This happens because the file isn't digitally signed (signing costs money every year). It's safe, and all the code is public on this page.
5. When it asks if VideoDodge should start with Windows, click **Yes**.

Done! You'll see a green "H" icon near the clock. That means VideoDodge is running.

## How to use it

1. Open a video in Cubase.
2. Move your mouse near the Video Player: it jumps to the opposite corner.
3. Hold Ctrl to keep it still, so you can move it, resize it or close it.
4. If you click on the video window, it stays still until you click back into Cubase.
5. Press F12 to turn VideoDodge off. Press F12 again to turn it back on.

## Start with Windows (on/off)

1. Right-click the green "H" icon near the clock. If you can't see it, click the small arrow (^) next to the clock first.
2. Click **Start with Windows** to turn it on or off. A check mark means it's on.

## Uninstall

1. Right-click the green "H" icon and remove the check from **Start with Windows**.
2. Right-click the icon again and click **Exit**.
3. Delete **VideoDodge.exe**.
4. Optional: delete the folder %AppData%\VideoDodge (type it in the File Explorer address bar). It only holds a tiny settings file.

## Troubleshooting

The video doesn't move
- VideoDodge looks for a window called exactly "Video Player". If your Cubase is in another language, the window may have a different name. In that case, use the script version below and change TITLE_REGEX.

My antivirus blocks it
- Some antivirus programs flag small unsigned tools by mistake. You can add VideoDodge.exe to your antivirus exceptions, or use the script version below.

## Advanced: use the script instead of the .exe

The .exe can't be changed. If you want to change the settings, use the script instead.

1. If VideoDodge.exe is running, close it first (right-click the icon, then **Exit**).
2. Install AutoHotkey v2 (free): https://www.autohotkey.com
3. Download **VideoDodge.ahk** from the windows folder here on GitHub.
4. Double-click **VideoDodge.ahk**.

To change the settings, open VideoDodge.ahk with Notepad. At the top you'll find:

- MARGIN: how close the mouse can get before the window moves (in pixels).
- EDGE_PAD: how far from the screen edges the window lands (in pixels).
- HOLD_KEY: the key that keeps the window still (Ctrl by default).
- TITLE_REGEX: the name of the video window. Change "Video Player" to the exact name your Cubase uses.

Save the file, then right-click the green "H" icon and click **Reload Script**.
