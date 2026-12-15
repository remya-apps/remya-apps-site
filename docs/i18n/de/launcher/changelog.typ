#import "/components.typ": *

#title[Änderungsprotokoll]

= v0.3.0 #release-date("2026-12-16") #badge("beta", "Beta")

- Datumsrechnung: eine Dauer addieren oder subtrahieren, zwei Daten vergleichen und eine Uhrzeit zwischen Zeitzonen umrechnen.
- Hefte einen Berechnungstyp an (Mathematik, Einheiten, Währung, Datum oder Bits), damit die nächste Eingabe in diesem Typ bleibt. Angeheftete Verlaufseinträge bleiben angeheftet, nachdem Launcher geschlossen und wieder geöffnet wurde.
- Dateiergebnisse nutzen die gemeinsamen Material-Dateisymbole. Vorschauen schließen SVG- und Rasterbilder ein.
- Erfordert Remy'a Core `v0.5.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[Versionshinweise auf GitHub]

= v0.2.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Anwendungen, Dateien, Lesezeichen und Browserverlauf teilen eine Rangfolge, sodass *Alle* das relevanteste Ergebnis zuerst zeigt.
- Klicke ein Ergebnis mit der rechten Maustaste, um seine Aktionen zu öffnen.
- Jede Ergebnisart hat ihre eigene Glyphenform.
- Symbole teilen den erzeugten Emoji-Katalog und dessen Suche.
- Das Kopieren eines Zeichens oder eines Taschenrechner-Ergebnisses schließt Launcher, wenn der Zwischenablagedienst die Kopie speichert.
- Erfordert Remy'a Core `v0.4.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[Versionshinweise auf GitHub]

= v0.1.1 #release-date("2026-11-27") #badge("beta", "Beta")

- Im residenten Modus geht die erste #kbd("Esc"), #kbd("Enter") oder andere Taste nach dem erneuten Öffnen von Launcher nicht mehr verloren.
- Weiterhin gebaut auf Basis von Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[Versionshinweise auf GitHub]

= v0.1.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Erstes Beta-Release, gebaut auf Basis von Remy'a Core `v0.3.0`.
- Konfigurierbarer residenter Start (`--background` und `top.remya.launcher.gui.service`), gesteuert über *Startmodus* in den Einstellungen.
- Direkter Einstiegspunkt für Zeichen (`remya_launcher --characters` und #kbd("Ctrl") + #kbd("8")) mit vereinheitlichten Filtern *Alle*, *Emoji* und *Symbole*.
- Chemie-Berechnungen im Taschenrechner: molare Masse und Konzentrationsumrechnungen.
- Abgestimmte Bereichs-Tastenkürzel und Navigation (#kbd("Ctrl") + #kbd("1") für Alle, #kbd("Ctrl") + #kbd("2") für Apps, #kbd("Ctrl") + #kbd("8") für Zeichen; #kbd("Right") für Dateipfad- und URL-Vervollständigung; #kbd("Tab") zum Wechseln von Web-Suchmaschinen).
- Dauerhafte Favicons im Web-Verlauf über Sitzungen hinweg.
- Vereinheitlichte Auswahlsteuerelemente in Material Design 3 Expressive in den Datei- und Web-Einstellungen.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[Versionshinweise auf GitHub]

= v0.1.0-dev.20261118.0 #release-date("2026-11-18") #badge("dev", "Dev")

- Erstes versioniertes Entwicklungs-Release.
- Suche in Alle & Apps sowie ein Fensterwechsler.
- Dateien: Suche nach Name und Inhalt, Vorschauen und Aktionen.
- Web: optionale Browserprofile und Suchmaschinen-Schlüsselwörter.
- Taschenrechner, Offline-Emoji-18 & Symbole sowie Zwischenablageverlauf.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Versionshinweise auf GitHub]
