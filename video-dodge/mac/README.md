# VideoDodge for macOS (beta)

Cubase's Video Player window moves out of the way when your mouse gets close, so it never covers what you need to click.

| Action | What happens |
|---|---|
| Move the mouse near the video | the window jumps to the farthest screen corner |
| Hold **Cmd** | the window stays in place: move it, resize it, close it |
| Click on the video window | it stays put while it's focused; dodging resumes when you click back into Cubase |
| **Ctrl+Option+Cmd+D** | turn VideoDodge on/off |

VideoDodge for Mac runs inside **Hammerspoon**, a free and open-source automation app for macOS. The installer sets everything up for you.

## Installation

1. Unzip and double-click **`install.command`**.
   - If macOS says it can't be opened: go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**. (Or right-click the file → Open.)
2. Follow the questions in the Terminal window: it installs Hammerspoon if needed and sets up VideoDodge.
3. **Last step (first time only):** in the Accessibility settings that open, turn **Hammerspoon** ON. Then click the Hammerspoon icon in the menu bar → **Reload Config**.
4. Open a video in Cubase and move your mouse near it.

## Uninstall

Double-click **`uninstall.command`**. Hammerspoon stays installed; delete it from Applications if you don't need it.

## Settings

The settings are at the top of `~/.hammerspoon/VideoDodge.lua` (distance, hold key, etc.). Open it with any text editor, then click **Reload Config** in the Hammerspoon menu.

`titlePattern` is the exact title of the video window ("Video Player"). If you use Cubase in another language and the window has a different title, change it there.

## Troubleshooting

- **Nothing happens:** make sure Hammerspoon is enabled in System Settings → Privacy & Security → Accessibility, then Reload Config.
- **Ctrl+Option+Cmd+D does nothing:** another app may use that shortcut. Change `toggleMods` / `toggleKey` in the settings.
- **The installer won't open:** open Terminal, type `bash ` (with a space) and drag `install.command` into the window, then press Enter.
