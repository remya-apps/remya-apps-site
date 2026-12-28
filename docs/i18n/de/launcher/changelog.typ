#import "/components.typ": *

#title[Änderungsprotokoll]

= v0.5.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Globale Tastenkürzel zum Öffnen von Launcher, Zwischenablageverlauf und Zeichen lassen sich in den Einstellungen ändern. Ein Tippen auf Super allein wird als Loslassen-Kürzel aufgezeichnet. Launcher installiert diese Bindungen nicht selbst.
- Tastenkürzel innerhalb von Launcher lassen sich ändern, löschen oder zurücksetzen. Die bisherigen Kombinationen bleiben die Standards. #kbd("Alt") + #kbd("1")–#kbd("9"), Bereichspräfixe, Vervollständigung mit #kbd("Right") und #kbd("Tab") für Web-Suchmaschinen bleiben fest.
- Die Oberfläche folgt der gemeinsamen Sprache von Remy'a. Die Seite Sprache schreibt diese gemeinsame Wahl, sodass sie für jede Remy'a-App gilt.
- Hinweise zum Zwischenablage-Limit auf Russisch und Ukrainisch verwenden die korrekte Pluralform für Anzahlen wie 1 und 21.
- Erfordert Remy'a Core `v0.7.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[Versionshinweise auf GitHub]

= v0.4.0 #release-date("2026-12-22") #badge("beta", "Beta")

- Der Taschenrechner akzeptiert gruppierte und natürlichsprachliche Daten, einschließlich Klammern, Monatsnamen, Formulierungen wie `3 days ago` und `in 2 weeks` sowie chinesischen Formen. Dieselben Lesarten erscheinen in Alle, wenn die Anfrage eindeutig eine Datumsberechnung ist.
- Fehlende oder veraltete Wechselkurse werden einmal pro Sitzung aktualisiert. Währungsergebnisse zeigen Flaggen, setzen `approx.` hinter einen gerundeten Betrag und listen Kurs und EZB-Datum auf zwei Zeilen. Aktualisieren bleibt verfügbar, wenn eine Aktualisierung fehlschlägt.
- Der Wechsel der Bereiche mit #kbd("Ctrl") + einer Ziffer behält die aktuelle Anfrage.
- Symbole lassen sich über Alltagsnamen und LaTeX-Befehle finden, etwa `in`, `belong to` oder `\in` für ∈. Ein exakter Symbolname steht über Emojis, die dieses Wort nur enthalten.
- Erfordert Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[Versionshinweise auf GitHub]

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
