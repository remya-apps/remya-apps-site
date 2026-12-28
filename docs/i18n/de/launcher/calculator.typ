#import "/components.typ": *

#title[Taschenrechner]

Drücke #kbd("Ctrl") + #kbd("5") oder tippe `=`, um den Taschenrechner zu öffnen. #kbd("Ctrl") + #kbd("5") ist der Standard und lässt sich unter #link("/docs/launcher/settings")[Tastenkürzel] ändern. Schnellergebnisse erscheinen auch im Standardbereich *Alle*. Berechnungen laufen lokal auf deinem Rechner.

- Alltagsmathematik mit Vervollständigungen und einem Verlauf früherer Ergebnisse.
- Werte mit Einheiten sowie Umrechnungen zwischen ihnen.
- Chemie-Berechnungen: molare Masse und Konzentrationsumrechnungen (gib eine chemische Formel oder molare Masse an), zum Beispiel:
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- Ganzzahlen in verschiedenen Zahlensystemen, Bitbreiten und Vorzeichenmodi.
- Prüfen, wie eine Zahl als FP32, FP16 oder BF16 gespeichert wird.
- Zeitzonenumrechnungen.
- Datumsrechnung: eine Dauer addieren oder subtrahieren (`today + 2 weeks 3 days`), mit Klammern gruppieren (`today - (2 weeks + 3 days)`), zwei Daten vergleichen (`today - 2025-01-01` oder `days until 2027-01-01`) und Formulierungen wie `3 days ago`, `in 2 weeks`, `3 weeks after Mar 20 2026` oder chinesische Formen wie `3天后` nutzen.
- Währungswechselkurse der Europäischen Zentralbank. Fehlen Kurse oder sind sie veraltet, ruft Launcher sie in dieser Sitzung einmal ab und zeigt das Ergebnis, sobald sie eintreffen. Eine fehlgeschlagene Aktualisierung behält die letzten nutzbaren Kurse; du kannst weiterhin mit *Aktualisieren* oder #kbd("Ctrl") + #kbd("R") aktualisieren. Dieses Tastenkürzel ist der Standard und lässt sich unter #link("/docs/launcher/settings")[Tastenkürzel] ändern. Währungsergebnisse zeigen Flaggen neben den Codes. Ein gerundeter Betrag ist mit `approx.` nach der Zahl gekennzeichnet. Kurs und EZB-Datum stehen auf zwei Zeilen unter dem Ergebnis.

Launcher wählt den Berechnungstyp anhand dessen, was du tippst. Hefte Mathematik, Einheiten, Währung, Datum oder Bits an, wenn die nächste Eingabe in diesem Typ bleiben soll. Ein angehefteter Verlaufseintrag bleibt angeheftet, nachdem du Launcher schließt und wieder öffnest.

#showcase("/showcase/launcher/launcher-calculator.svg", "Taschenrechner, der eine Eingabe als Datum und eine andere als Mathematik liest", caption: [Derselbe Bereich liest einen Datumsausdruck und gewöhnliche Mathematik. Hefte einen Typ an, damit die nächste Eingabe in diesem Typ bleibt.])

Die FP8-Inspektion bleibt vorerst zurückgestellt.
