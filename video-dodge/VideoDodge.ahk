; =====================================================================
;  VideoDodge v0.1 - la finestra video di Cubase si sposta quando
;  il mouse si avvicina. Tieni premuto CTRL per poterla prendere.
;  Richiede AutoHotkey v2 (https://www.autohotkey.com)
; =====================================================================
#Requires AutoHotkey v2.0
#SingleInstance Force
CoordMode "Mouse", "Screen"
SetWinDelay -1

; ---------------- IMPOSTAZIONI ----------------
MARGIN      := 40     ; px: quanto vicino deve arrivare il mouse prima che la finestra scappi
EDGE_PAD    := 10     ; px: distanza dai bordi dello schermo quando si sposta
CHECK_MS    := 40     ; ogni quanti ms controllare il mouse
COOLDOWN_MS := 350    ; pausa minima tra due spostamenti (evita "saltelli")
HOLD_KEY    := "Ctrl" ; tasto che, tenuto premuto, blocca la finestra
TITLE_REGEX := "i)^Video Player$"   ; titolo esatto della finestra video
PROCESS_REGEX := "i)^(Cubase|Nuendo)" ; programma a cui appartiene
; -----------------------------------------------

global gEnabled := true
global gTarget := 0          ; finestra video trovata
global gLastMove := 0
global gLastSearch := 0

A_IconTip := "VideoDodge - F12 accende/spegne"
SetTimer CheckMouse, CHECK_MS
STARTUP_LNK := A_Startup "\VideoDodge.lnk"
A_TrayMenu.Add()
A_TrayMenu.Add("Avvia con Windows", ToggleStartup)
if FileExist(STARTUP_LNK)
    A_TrayMenu.Check("Avvia con Windows")
ShowTip("VideoDodge attivo`nF12: on/off")

; F12 = accende / spegne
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

    ; trova la finestra video se non ce l'abbiamo (max una ricerca al secondo)
    if !(gTarget && WinExist("ahk_id " gTarget)) {
        gTarget := 0
        if (A_TickCount - gLastSearch < 1000)
            return
        gLastSearch := A_TickCount
        gTarget := FindVideoWindow()
        if !gTarget
            return
    }

    ; se la finestra e' attiva (ci hai cliccato sopra) o ridotta a icona, non fare niente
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

    ; scegli l'angolo dello schermo piu' lontano dal mouse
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

ToggleStartup(ItemName, ItemPos, MyMenu) {
    if FileExist(STARTUP_LNK) {
        FileDelete STARTUP_LNK
        MyMenu.Uncheck(ItemName)
        ShowTip("VideoDodge non partira' piu' con Windows")
    } else {
        FileCreateShortcut A_ScriptFullPath, STARTUP_LNK, A_ScriptDir
        MyMenu.Check(ItemName)
        ShowTip("VideoDodge partira' con Windows")
    }
}
