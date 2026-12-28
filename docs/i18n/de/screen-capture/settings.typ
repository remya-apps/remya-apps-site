#import "/components.typ": *

#title[Einstellungen]

Öffne die Screen-Capture-Einstellungen über die Aktion *Settings* des App-Eintrags oder führe aus:

#raw("remya_screen_capture --settings", block: true, lang: "fish")

= Screenshots

Der Dateiname, der beim Speichern eines Screenshots verwendet wird. Standard ist `Screenshot_{date}_{time}`. Ein Name kann außerdem `{year}`, `{month}`, `{day}`, `{hour}`, `{minute}`, `{second}`, `{width}` und `{height}` verwenden. Er darf kein `/` enthalten und höchstens 200 Zeichen lang sein.

= Aufnahme

Ob Systemton, Mikrofon und Mauszeiger standardmäßig mit aufgenommen werden. Das Mikrofon selbst wählst du in der Einrichtungsleiste der Aufnahme.

= Farbwähler

- *Nach der Auswahl*: kopieren und öffnen, nur kopieren oder nur öffnen.
- *Formate*: das Standardformat, durch welche Formate gewechselt werden kann und Ausgabe in Großbuchstaben.
- *Verlauf*: wie viele aufgenommene Farben behalten werden (0–128).

= Texterkennung

- *Nach der Erkennung*: Ergebnis kopieren und anzeigen, nur kopieren oder das Panel ohne Kopieren öffnen.
- *Textlayout*: Auto, Zeilen, Absatz oder Code. Auto verwendet Code für Monospace-Text und sonst Zeilen.
- *Codesymbole wiederherstellen*: im Code-Layout Ligaturen und vollbreite Satzzeichen zurück in ASCII wandeln.
- *Modell*: Fast, Balanced (Standard) oder Accurate. Modelle werden bei Bedarf heruntergeladen.
- *Downloadquelle*: Hugging Face oder ModelScope. Ist eine Quelle nicht erreichbar, wird die andere verwendet.

= Startverhalten

Wähle zwischen *Schnellstart* (Standard) und *Bei Bedarf*. Schnellstart hält Screen Capture im Hintergrund bereit, sodass Aufnahme-Overlays sofort erscheinen.

= Sprache

Die Oberflächensprache wird über #link("/docs/core")[Remy'a Core] mit deinen anderen Remy'a-Apps geteilt. Wähle aus 20 Sprachen oder behalte die Systemsprache. Die Wahl gilt für jede Remy'a-App.

= Design

Das Material-Design wird über #link("/docs/core")[Remy'a Core] mit deinen anderen Remy'a-Apps geteilt.

#note[
  Ist eine gespeicherte Einstellung ungültig, zeigt Screen Capture das Problem in einem Fenster, bevor die Aufnahme startet. Korrigiere die Einstellung und führe denselben Befehl erneut aus.
]
