# VideoDodge for Windows

For Cubase on Windows: the video window jumps to the opposite corner when your mouse gets close, so it never covers what you want to reach.

## Controls

| Action | What happens |
|---|---|
| Move the mouse near the video | the window jumps to the farthest corner |
| Hold **Ctrl** | the window stays still: you can grab it, move it, resize it, close it |
| Click on the video window | it stays still while it's active; it starts moving again when you click back in Cubase |
| **F12** | turns VideoDodge on / off |

## Installation

**Option A – VideoDodge.exe (no AutoHotkey needed)**

1. Download `VideoDodge.exe`: [Download from Releases](LINK)
2. Put it in a folder where it will stay (for example `Documents\VideoDodge`), **not in Downloads**: the autostart shortcut points to that exact path, so if you move or delete the file later, autostart will stop working.
3. Double-click `VideoDodge.exe`.
4. Open a video in Cubase.

> **Windows SmartScreen warning:** the exe is not signed, so Windows may show a "Windows protected your PC" warning. Click **More info** → **Run anyway**.

**Option B – run the script**

1. Install **AutoHotkey v2**: https://www.autohotkey.com
2. Double-click `VideoDodge.ahk` (a green "H" icon appears near the clock).
3. Open a video in Cubase.

## Settings

If you want to change the settings, use Option B (the `VideoDodge.ahk` script): in the exe they are built in and can't be changed.

At the top of `VideoDodge.ahk`: margin, distance from the screen edges, hold key, etc.

`TITLE_REGEX` is the title of the video window: in English and Italian Cubase it's "Video Player". If you use Cubase in another language, set `TITLE_REGEX` to the exact title of your video window.

## Start with Windows

The first time you run it, VideoDodge asks whether it should start automatically with Windows.
You can change this anytime: right-click the VideoDodge icon in the taskbar → Start with Windows.
