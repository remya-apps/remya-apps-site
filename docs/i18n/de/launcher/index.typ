#import "/components.typ": *

#title[Übersicht]

Remy'a Launcher ist ein tastaturzentrierter Launcher für Hyprland. Ein einziges Suchfeld findet Apps, Dateien, Browser-Lesezeichen und -Verlauf sowie offene Fenster und dient zugleich als Taschenrechner, Emoji-Auswahl und Zwischenablageverlauf.

#warning[
  Launcher befindet sich in der *Beta*. Es setzt ein zusätzlich installiertes #link("/docs/core")[Remy'a Core] voraus, und Tastenkürzel oder Verhalten können sich noch weiterentwickeln.
]

#showcase("/showcase/launcher/launcher-all.svg", "Launcher-Suche mit Apps, Dateien und Berechnungen", caption: [Ein Suchfeld ordnet Apps, Dateien, Seiten und Berechnungen gemeinsam ein.])

= Highlights

- *Apps und Fenster*: Apps starten, zu ihren offenen Fenstern springen oder zwischen Hyprland-Fenstern wechseln.
- *Dateien*: Nach Dateinamen oder innerhalb von Dateien suchen, mit gemeinsamen Dateisymbolen, einer Live-Vorschau (einschließlich SVG- und Rasterbildern) und Schnellaktionen.
- *Web*: Lesezeichen und Verlauf aus Firefox und Chromium öffnen (Opt-in) oder mit Schlüsselwörtern im Web suchen.
- *Taschenrechner*: Mathematik, Einheiten, Chemie, gruppierte und gesprochene Daten, Zeitzonen und Wechselkurse — alles lokal auf deinem Gerät. Fehlende oder veraltete Kurse werden einmal pro Sitzung aktualisiert. Hefte einen Berechnungstyp an, und hefte Verlaufseinträge an, damit sie nach dem erneuten Öffnen von Launcher bleiben.
- *Zeichen (Emojis & Symbole)*: der vollständige Emoji-18.0-Satz in 7 Sprachen plus Symbole, offline nach Namen durchsuchbar, einschließlich Alltags- und LaTeX-Namen.
- *Zwischenablageverlauf*: alles, was du kopierst, einschließlich Bildern, mit Anheft-Funktion.
- *Optionaler Schnellstart*: Launcher im Hintergrund resident halten, sodass er sich sofort öffnet.
- *Deine Sprache und Tastenkürzel*: Die Oberfläche folgt der gemeinsamen Sprache von Remy'a. Desktop- und In-App-Tastenkürzel lassen sich in den Einstellungen ändern. Die Kombinationen unten sind die Standards.

Alles ist über die Tastatur erreichbar: Wechsle Bereiche mit #kbd("Ctrl") + #kbd("1")–#kbd("8") oder einem einstelligen Präfix. Der Wechsel mit diesen Tastenkürzeln behält die aktuelle Anfrage.

= Erste Schritte

+ #link("/docs/launcher/install")[Installiere Launcher] und #link("/docs/launcher/install#set-up-keyboard-bindings")[belege Tasten] in Hyprland.
+ Erfahre, wie du #link("/docs/launcher/search")[suchst und startest].
+ Der #link("/docs/launcher/benchmark")[Benchmark] misst beide Startmodi und den residenten Arbeitsspeicher dieses Releases.
