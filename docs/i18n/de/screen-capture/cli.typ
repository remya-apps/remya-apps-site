#import "/components.typ": *

#title[Befehlszeile]

Die ausführbare Datei heißt `remya_screen_capture` und wird nach `~/.local/bin` installiert. Aufnahmeaktionen sind Unterbefehle. Ohne Befehl öffnet Screen Capture den Bereichsmodus. `--record`, `--color-picker` und `--mode color` werden nicht mehr akzeptiert.

#table(
  columns: 2,
  table.header([Befehl], [Aktion]),
  [`remya_screen_capture` / `region`], [Öffnet das Bereichs-Overlay. Links ziehen, dann Kopieren, Bearbeiten oder Scrollen. Scrollen kann automatisch oder von Hand erfolgen. Ein Klick kopiert den gesamten Bildschirm.],
  [`remya_screen_capture window`], [Öffnet das Overlay im Fenstermodus.],
  [`remya_screen_capture text`], [Wählt einen Bereich und kopiert dessen Text, oder klickt ein Fenster.],
  [`remya_screen_capture qr`], [Wählt einen Bereich und scannt dessen QR-Codes, oder klickt ein Fenster.],
  [`remya_screen_capture screen`], [Nimmt den Bildschirm unter dem Zeiger auf und zeigt die Ergebnisleiste. Kein Auswahl-Overlay.],
  [`remya_screen_capture record`], [Öffnet die Einrichtung des Aufnahmebereichs oder schaltet die laufende Aufnahmesitzung um.],
  [`remya_screen_capture color`], [Startet direkt im Farbwähler-Modus.],
  [`remya_screen_capture ruler`], [Misst Entfernungen und Flächen auf dem Bildschirm unter dem Zeiger.],
  [`remya_screen_capture --settings [page]`], [Öffnet die Einstellungen, optional auf einer bestimmten Seite: `recording`, `color-picker`, `text-recognition`, `screenshot`, `startup`, `language` oder `material-theme`.],
  [`remya_screen_capture --background`], [Startet den vorgewärmten residenten Prozess, der von `top.remya.screen_capture.gui.service` genutzt wird, wenn Schnellstart aktiviert ist.],
)

`--background` lässt sich nicht mit einem Befehl oder `--settings` kombinieren. Ein unbekannter Befehl oder eine unbekannte Einstellungsseite beendet sich mit Status 64.
