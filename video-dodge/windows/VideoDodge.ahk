; =====================================================================
;  VideoDodge v0.1 - the Cubase video window moves away when the
;  mouse gets close. Hold CTRL to grab it.
;  Requires AutoHotkey v2 (https://www.autohotkey.com)
; =====================================================================
#Requires AutoHotkey v2.0
#SingleInstance Force
CoordMode "Mouse", "Screen"
SetWinDelay -1

; ---------------- SETTINGS ----------------
MARGIN      := 40     ; px: how close the mouse can get before the window moves away
EDGE_PAD    := 10     ; px: distance from the screen edges after moving
CHECK_MS    := 40     ; how often (ms) to check the mouse position
COOLDOWN_MS := 350    ; minimum pause between two moves (prevents "jumping")
HOLD_KEY    := "Ctrl" ; key that, while held down, keeps the window still
TITLE_REGEX := "i)^Video Player$"   ; exact title of the video window
PROCESS_REGEX := "i)^(Cubase|Nuendo)" ; program the window belongs to
; ------------------------------------------

global gEnabled := true
global gTarget := 0          ; video window found
global gLastMove := 0
global gLastSearch := 0

A_IconTip := "VideoDodge - F12 toggles on/off"
SetTimer CheckMouse, CHECK_MS
STARTUP_LNK := A_Startup "\VideoDodge.lnk"
SETTINGS_DIR := A_AppData "\VideoDodge"
SETTINGS_INI := SETTINGS_DIR "\settings.ini"
A_TrayMenu.Add()
A_TrayMenu.Add("Start with Windows", ToggleStartup)
if FileExist(STARTUP_LNK)
    A_TrayMenu.Check("Start with Windows")
; if autostart is on, refresh the shortcut (in case the file was moved)
if FileExist(STARTUP_LNK)
    SetStartup(true)
FirstRunAsk()
ShowTip("VideoDodge running`nF12: on/off")

; F12 = toggle on / off
F12:: {
    global gEnabled
    gEnabled := !gEnabled
    ShowTip(gEnabled ? "VideoDodge ON" : "VideoDodge OFF")
}

CheckMouse() {
    global gEnabled, gTarget, gLastMove, gLastSearch
    if !gEnabled
        return
    if GetKeyState(HOLD_KEY, "P")
        return

    ; find the video window if we don't have it yet (at most one search per second)
    if !(gTarget && WinExist("ahk_id " gTarget)) {
        gTarget := 0
        if (A_TickCount - gLastSearch < 1000)
            return
        gLastSearch := A_TickCount
        gTarget := FindVideoWindow()
        if !gTarget
            return
    }

    ; if the window is active (you clicked on it) or minimized, do nothing
    if WinActive("ahk_id " gTarget)
        return
    if (WinGetMinMax("ahk_id " gTarget) = -1)
        return
    if (A_TickCount - gLastMove < COOLDOWN_MS)
        return

    MouseGetPos &mx, &my
    WinGetPos &wx, &wy, &ww, &wh, "ahk_id " gTarget

    if !InRect(mx, my, wx, wy, ww, wh, MARGIN)
        return

    ; pick the screen corner farthest from the mouse
    GetWorkArea(wx + ww // 2, wy + wh // 2, &L, &T, &R, &B)
    corners := [[L + EDGE_PAD, T + EDGE_PAD], [R - ww - EDGE_PAD, T + EDGE_PAD]
              , [L + EDGE_PAD, B - wh - EDGE_PAD], [R - ww - EDGE_PAD, B - wh - EDGE_PAD]]
    best := 0, bestDist := -1
    for c in corners {
        if InRect(mx, my, c[1], c[2], ww, wh, MARGIN)
            continue
        cx := c[1] + ww / 2, cy := c[2] + wh / 2
        d := (cx - mx) ** 2 + (cy - my) ** 2
        if (d > bestDist)
            best := c, bestDist := d
    }
    if best {
        WinMove best[1], best[2], , , "ahk_id " gTarget
        gLastMove := A_TickCount
    }
}

FindVideoWindow() {
    for hwnd in WinGetList() {
        try {
            pn := WinGetProcessName("ahk_id " hwnd)
            t := WinGetTitle("ahk_id " hwnd)
        } catch {
            continue
        }
        if (pn ~= PROCESS_REGEX) && (t ~= TITLE_REGEX)
            return hwnd
    }
    return 0
}

InRect(px, py, x, y, w, h, m) {
    return (px >= x - m && px <= x + w + m && py >= y - m && py <= y + h + m)
}

GetWorkArea(x, y, &L, &T, &R, &B) {
    Loop MonitorGetCount() {
        MonitorGet A_Index, &ml, &mt, &mr, &mb
        if (x >= ml && x < mr && y >= mt && y < mb) {
            MonitorGetWorkArea A_Index, &L, &T, &R, &B
            return
        }
    }
    MonitorGetWorkArea MonitorGetPrimary(), &L, &T, &R, &B
}

ShowTip(msg) {
    ToolTip msg
    SetTimer () => ToolTip(), -2000
}

SetStartup(enable) {
    if enable {
        FileCreateShortcut A_ScriptFullPath, STARTUP_LNK, A_ScriptDir
        A_TrayMenu.Check("Start with Windows")
    } else {
        if FileExist(STARTUP_LNK)
            FileDelete STARTUP_LNK
        A_TrayMenu.Uncheck("Start with Windows")
    }
}

ToggleStartup(ItemName, ItemPos, MyMenu) {
    enable := !FileExist(STARTUP_LNK)
    SetStartup(enable)
    ShowTip(enable ? "VideoDodge will start with Windows" : "VideoDodge will no longer start with Windows")
}

FirstRunAsk() {
    DirCreate SETTINGS_DIR
    if (IniRead(SETTINGS_INI, "General", "AskedStartup", "0") = "1")
        return
    res := MsgBox("Do you want VideoDodge to start automatically with Windows?`n`nYou can change this anytime from the tray icon menu.", "VideoDodge", "YesNo Iconi")
    SetStartup(res = "Yes")
    IniWrite "1", SETTINGS_INI, "General", "AskedStartup"
}
