#import "/components.typ": *

#title[Benchmark]

Der Release-Benchmark prüft, dass eine installierte Bar in einer echten Hyprland-Sitzung im Leerlauf innerhalb eines Arbeitsspeicher- und CPU-Budgets bleibt. Ein Release wird nur veröffentlicht, wenn dieses Bundle besteht. Die Zeile Performance in der README ist dieses Ergebnis.

= Warum

Bar startet mit der grafischen Sitzung und bleibt aktiv, daher fällt ein Release, das unbemerkt mehr Arbeitsspeicher oder CPU verbraucht, hier auf. Die Prüfung misst weder die Pop-up-Animation noch den ersten Start. Die Leiste läuft bereits, und die Frage ist, was sie kostet, während du sie nicht benutzt.

= So wird gemessen

`benchmark/run.py` im Bar-Repository legt die Grenzen fest. Der Abtastcode wird mit den anderen Remy'a-Apps geteilt und liegt in Remy'a Core unter `tool/benchmark/`. Das Skript misst den installierten Release-Befehl `~/.local/bin/remya_bar`, keinen Debug-Build.

- Es wartet zwei Minuten, damit die ersten Aktualisierungen von Wetter, KI-Nutzung und Konto abschließen können.
- In den nächsten fünf Minuten erfasst es die proportionale Satzgröße (PSS) der Leiste und ihrer Kindprozesse sowie die CPU-Zeit der cgroup `top.remya.bar.service`.
- Der Arbeitsspeicher ist der Median der PSS, in MiB. Ein Kindprozess, der sich nicht auslesen lässt, fällt auf die residente Satzgröße zurück.
- Die CPU ist der Mittelwert der cgroup über dieses Zeitfenster, als Prozent eines Kerns. 100 % bedeutet, dass ein Kern die ganze Zeit ausgelastet ist.
- Der Lauf schlägt fehl, wenn einer der Werte über seiner Grenze liegt. Startet der Dienst während des Zeitfensters neu, schlägt der Lauf fehl, statt eine gemischte Probe zu melden.

Führe es am Netz aus, in der Hyprland-Sitzung, die du tatsächlich nutzt, mit den üblichen Displays und ohne Build oder andere schwere Arbeit. Lass die Leiste und ihre Panels in Ruhe. Vergleiche Ergebnisse nur zwischen Läufen mit denselben Displays.

#raw("python benchmark/run.py", block: true, lang: "fish")

`python benchmark/run.py --output result.json` schreibt denselben Datensatz, den das Release festschreibt.

= v0.5.0

Gemessen am 2026-12-16 auf einem Intel Core Ultra 7 255H mit 3 Displays. Der Lauf hat bestanden.

#table(
  columns: 4,
  table.header([Kennzahl], [Ergebnis], [Grenze], [Bedeutung]),
  [Arbeitsspeicher], [274 MiB], [375 MiB], [Median der PSS von Leiste und Kindprozessen über fünf Leerlaufminuten.],
  [CPU], [5,6 % eines Kerns], [16 %], [Mittlere CPU von `top.remya.bar.service` im selben Zeitfenster.],
)

Die residente Leiste nutzt im Leerlauf 274 MiB und 5,6 % eines CPU-Kerns.

Der festgeschriebene Datensatz ist #link("https://github.com/remya-apps/remya-bar/blob/v0.5.0/benchmark/results/0.5.0.json")[`benchmark/results/0.5.0.json`]. Er enthält die SHA-256 des gemessenen Bundles, sodass die Zahl an dieses Archiv gebunden bleibt.

Einrichtung und die übrigen Prüfungen stehen auf der Seite #link("/docs/bar/development")[Entwicklung].
