# VideoDodge

Per Cubase su Windows: la finestra video si sposta nell'angolo opposto quando il mouse si avvicina, così non copre quello che vuoi raggiungere.

## Comandi

| Azione | Cosa fa |
|---|---|
| Avvicini il mouse al video | la finestra scappa nell'angolo più lontano |
| Tieni premuto **Ctrl** | la finestra resta ferma: puoi prenderla, spostarla, ridimensionarla, chiuderla |
| Clicchi sulla finestra video | finché è attiva resta ferma; riparte quando torni a cliccare in Cubase |
| **F12** | accende / spegne VideoDodge |

## Installazione

1. Installa **AutoHotkey v2**: https://www.autohotkey.com
2. Doppio clic su `VideoDodge.ahk` (compare l'icona verde "H" vicino all'orologio).
3. Apri un video in Cubase.

## Impostazioni

In cima a `VideoDodge.ahk`: margine, distanza dai bordi, tasto di blocco, ecc.

`TITLE_REGEX` è il titolo della finestra video: in Cubase in inglese e in italiano è "Video Player". Se usi Cubase in un'altra lingua devi inserire in `TITLE_REGEX` il titolo esatto della tua finestra video.

## Avvio automatico

Clic destro sull'icona di VideoDodge nella barra delle applicazioni → Avvia con Windows.
