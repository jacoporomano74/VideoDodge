# VideoDodge

Per Cubase su Windows: la finestra video si sposta nell'angolo opposto quando il mouse si avvicina, così non copre quello che vuoi raggiungere.

## Comandi

| Azione | Cosa fa |
|---|---|
| Avvicini il mouse al video | la finestra scappa nell'angolo più lontano |
| Tieni premuto **Ctrl** | la finestra resta ferma: puoi prenderla, spostarla, ridimensionarla, chiuderla |
| Clicchi sulla finestra video | finché è attiva resta ferma; riparte quando torni a cliccare in Cubase |
| **F12** | accende / spegne VideoDodge |
| **Ctrl+Alt+V** | memorizza a mano la finestra sotto il mouse come "finestra video" |

## Installazione

1. Installa **AutoHotkey v2**: https://www.autohotkey.com
2. Doppio clic su `VideoDodge.ahk` (compare l'icona verde "H" vicino all'orologio).
3. Apri un video in Cubase.

Se la finestra non scappa: tieni premuto Ctrl, porta il mouse sopra il video e premi **Ctrl+Alt+V**. Comparirà il titolo della finestra: mandalo a chi sviluppa, serve a farla riconoscere in automatico.

## Impostazioni

In cima a `VideoDodge.ahk`: margine, distanza dai bordi, tasto di blocco, ecc.

`TITLE_REGEX` è il titolo della finestra video: in Cubase in inglese e in italiano è "Video Player". Se usi Cubase in un'altra lingua puoi cambiarlo con il titolo che vedi tu, oppure scegliere la finestra a mano con **Ctrl+Alt+V**.

## Avvio automatico

`Win+R` → `shell:startup` → mettici un collegamento a `VideoDodge.ahk`.
