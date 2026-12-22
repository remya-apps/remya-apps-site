#import "/components.typ": *

#title[Screenshots & Bearbeitung]

= Screenshot aufnehmen

Drücke dein Screenshot-Tastenkürzel. Der Bildschirm friert sofort ein, sodass geöffnete Menüs und Hover-Effekte genau so bleiben, wie sie waren. Wähle dann aus, was aufgenommen werden soll:

- *Bereich*: mit gedrückter linker Maustaste ziehen, um einen beliebigen Bereich auszuwählen (bleibt auf den Startbildschirm begrenzt), oder klicken, um den gesamten Bildschirm aufzunehmen. Zeigerhinweise erscheinen neben der Farblupe.
- *Fenster*: ein einzelnes Fenster auswählen. Ein Klick kopiert es, und #kbd("Enter") öffnet es im Editor.
- *Text*: Ziehen kopiert erkannten Text. Ein Klick liest das Fenster unter dem Zeiger oder den gesamten Bildschirm, wenn kein Fenster da ist. Halte #kbd("Shift"), um die Auswahl anzupassen, und wähle dann *Text extrahieren*.
- *QR-Code*: Ziehen scannt sofort. Ein Klick scannt das Fenster. Dekodierter Text wird kopiert, und ein einzelner `http`- oder `https`-Link bietet *Öffnen*. Halte #kbd("Shift") und wähle dann *QR scannen*, um zuerst anzupassen.
- *Scrollen*: einen Bereich auswählen und dann *Scrollen* wählen. Screen Capture kann die Seite für dich scrollen, oder du scrollst von Hand, und es fügt die Einzelbilder zu einem langen Bild zusammen.

Drücke #kbd("Tab"), um zwischen Bereich, Fenster, Text und QR-Code zu wechseln. Nach dem Ziehen eines Bereichs mit der linken Maustaste wähle *Kopieren* (#kbd("Ctrl") + #kbd("C")), *Bearbeiten* (#kbd("Enter")) oder *Scrollen*.

`remya_screen_capture screen` nimmt den Bildschirm unter dem Zeiger auf und öffnet die Ergebnisleiste (kopieren, speichern oder bearbeiten) ohne das Overlay.

Zur Feinabstimmung einer Auswahl halte beim Ziehen #kbd("Shift") gedrückt, um das Seitenverhältnis beizubehalten, verschiebe die Kanten um 1 Pixel mit den Pfeiltasten oder um 10 Pixel mit #kbd("Shift") + Pfeiltasten.

= Scroll-Aufnahme

Nachdem du *Scrollen* gewählt hast, startet das Panel im automatischen Modus. Das Overlay hält den Zeiger aus dem Bild. Klicke in die Auswahl, um festzulegen, wo das Rad dreht. Bewegst oder nutzt du den Zeiger, pausiert das automatische Scrollen, bis du aufhörst.

Wähle *Von Hand scrollen* oder drücke #kbd("M"), um die Seite selbst zu scrollen. Scrolle in der Auswahl nach unten. Scrollst du zu weit, scrolle ein Stück zurück, bis der Inhalt wieder übereinstimmt. Drücke erneut #kbd("M"), um zum automatischen Scrollen zurückzukehren.

Drücke #kbd("Enter") oder wähle *Fertig*, um das Bild zu behalten. #kbd("Esc") geht zurück.

= Markieren und zuschneiden

Nach der Aufnahme öffnet sich das Bild im integrierten Editor. Zeichne Markierungen, schneide zu und kopiere das Ergebnis anschließend in die Zwischenablage oder speichere es in deinem Bilder-Ordner. Der gespeicherte Name folgt dem Muster in den #link("/docs/screen-capture/settings#screenshots")[Einstellungen] (Standard ist `Screenshot_{date}_{time}`). Die Farbsteuerung kann ein Pixel aus dem Screenshot aufnehmen, mit Lupe und HEX, RGB, HSL oder OKLCH. Textmarkierungen wählen eine Schrift aus einer Liste, die jede Familie in ihrer eigenen Schriftart zeichnet. Spotlights dimmen den Rest des Bildes um eine Form, und abgerundete Rechtecke ergänzen das Rechteck-Werkzeug.

#table(
  columns: 2,
  table.header([Tastenkürzel], [Aktion]),
  [#kbd("Ctrl") + #kbd("Z") / #kbd("Ctrl") + #kbd("Y")], [Markierung oder Zuschnitt rückgängig machen / wiederherstellen.],
  [#kbd("Ctrl") + #kbd("C") / #kbd("Ctrl") + #kbd("S")], [Bild kopieren / im Bilder-Ordner speichern.],
  [#kbd("Ctrl") + #kbd("D")], [Auswahl duplizieren.],
  [#kbd("[") / #kbd("]")], [Pinsel oder Strichstärke verkleinern / vergrößern.],
  [#kbd("Ctrl") + #kbd("+") / #kbd("-") / #kbd("0") / #kbd("1")], [Hineinzoomen, herauszoomen, an Fenster anpassen oder in 100 % anzeigen.],
  [#kbd("Space") + Ziehen], [In einem vergrößerten Bild verschieben.],
  [#kbd("Enter") / #kbd("Delete")], [Zuschnitt anwenden / ausgewählte Markierung löschen.],
  [#kbd("Esc")], [Aktuelles Werkzeug abbrechen oder Editor schließen.],
)
