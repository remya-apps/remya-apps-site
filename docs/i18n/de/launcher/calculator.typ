#import "/components.typ": *

#title[Taschenrechner]

Drücke #kbd("Ctrl") + #kbd("5") oder tippe `=`, um den Taschenrechner zu öffnen. Schnellergebnisse erscheinen auch im Standardbereich *Alle*. Berechnungen laufen lokal auf deinem Rechner.

- Alltagsmathematik mit Vervollständigungen und einem Verlauf früherer Ergebnisse.
- Werte mit Einheiten sowie Umrechnungen zwischen ihnen.
- Chemie-Berechnungen: molare Masse und Konzentrationsumrechnungen (gib eine chemische Formel oder molare Masse an), zum Beispiel:
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- Ganzzahlen in verschiedenen Zahlensystemen, Bitbreiten und Vorzeichenmodi.
- Prüfen, wie eine Zahl als FP32, FP16 oder BF16 gespeichert wird.
- Zeitzonenumrechnungen.
- Datumsrechnung: eine Dauer addieren oder subtrahieren (`today + 2 weeks 3 days`) oder zwei Daten vergleichen (`today - 2025-01-01`).
- Währungswechselkurse der Europäischen Zentralbank (werden nur auf ausdrückliche Aktualisierung abgerufen).

Launcher wählt den Berechnungstyp anhand dessen, was du tippst. Hefte Mathematik, Einheiten, Währung, Datum oder Bits an, wenn die nächste Eingabe in diesem Typ bleiben soll. Ein angehefteter Verlaufseintrag bleibt angeheftet, nachdem du Launcher schließt und wieder öffnest.

#showcase("/showcase/launcher/launcher-calculator.svg", "Taschenrechner, der eine Eingabe als Datum und eine andere als Mathematik liest", caption: [Derselbe Bereich liest einen Datumsausdruck und gewöhnliche Mathematik. Hefte einen Typ an, damit die nächste Eingabe in diesem Typ bleibt.])

Die FP8-Inspektion bleibt vorerst zurückgestellt.
