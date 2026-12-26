#import "/components.typ": *

#title[Benchmark]

Der Release-Benchmark misst, wie schnell das Bereichs-Overlay sich öffnet und was der vorgewärmte Prozess im Leerlauf kostet. Ein Release wird nur veröffentlicht, wenn das installierte Bundle besteht. Die Zeile Performance in der README ist dieses Ergebnis.

= Warum

Ein Screenshot-Tastenkürzel nützt nur, wenn das Overlay steht, bevor sich etwas auf dem Bildschirm ändert. Screen Capture kann bei Bedarf starten oder resident bleiben. Der residente Prozess muss außerdem klein bleiben, weil er auf das nächste Tastenkürzel wartet. Die Prüfung öffnet das echte Bereichs-Overlay auf jedem angeschlossenen Display. Sie nimmt kein Video auf und startet den Editor nicht.

= So wird gemessen

`benchmark/run.py` im Screen-Capture-Repository legt die Grenzen fest. Der Zeit- und Abtastcode wird geteilt und liegt in Remy'a Core unter `tool/benchmark/`. Das Skript misst das installierte `~/.local/bin/remya_screen_capture`.

Der Start ist der Median von 10 Öffnungen nach einem verworfenen Aufwärmen. Die Zeitmessung beginnt, bevor der Befehl gestartet wird, und endet, wenn das Bereichs-Overlay auf jedem Display Flutter-Inhalt in der endgültigen Größe committet hat. Dieser Zeitpunkt wird aus dem Wayland-Protokoll-Log gelesen, daher ist die spätere Präsentationsverzögerung des Compositors nicht enthalten. Eine Ebene zählt erst, nachdem ihr Elternfenster gemappt ist und die Flutter-Subsurface einen Puffer der konfigurierten Größe hat.

- *Bei Bedarf* führt `remya_screen_capture region` mit ausgeschaltetem Schnellstart aus. Jedes Öffnen ist ein neuer Prozess. Escape schließt ihn.
- *Resident* ist derselbe Befehl mit eingeschaltetem Schnellstart. Der vorgewärmte Prozess antwortet.
- *Arbeitsspeicher* ist der Median der PSS dieses vorgewärmten Prozesses und seiner Kindprozesse über 60 Leerlaufsekunden, gemessen nach drei Öffnungen und Schließungen.
- *CPU* ist die mittlere CPU der cgroup `top.remya.screen_capture.gui.service` im selben Zeitfenster, als Prozent eines Kerns.

Der Lauf schaltet `resident-startup` um und stellt es sowie die Vorwärm-Unit wieder her, wenn er fertig ist. Schließe Screen Capture, bevor du startest. Overlays öffnen und schließen sich mehrere Minuten lang, also lass Tastatur und Zeiger in Ruhe.

Führe es am Netz aus, in der üblichen Hyprland-Sitzung, mit den üblichen Displays und ohne Build oder andere schwere Arbeit. Vergleiche Ergebnisse nur zwischen Läufen mit denselben Displays. Weil die Zeitmessung auf jeden Ausgang wartet, ist ein anderes Monitor-Layout eine andere Messung.

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.7.1

Gemessen am 2026-12-26 auf einem Intel Core Ultra 7 255H mit 3 Displays. Jede Startzahl ist der Median von 10 Öffnungen. Die Grenzen für dieses Release sind 500 ms, 100 MiB und 1 % CPU.

#table(
  columns: 4,
  table.header([Kennzahl], [Ergebnis], [Grenze], [Bedeutung]),
  [Bei Bedarf], [391 ms], [500 ms], [Bei jedem Öffnen ein neuer Prozess, Schnellstart aus.],
  [Resident], [194 ms], [500 ms], [Der vorgewärmte Prozess antwortet, auf jedem Display.],
  [Arbeitsspeicher], [65 MiB], [100 MiB], [Median der PSS der vorgewärmten App über 60 Leerlaufsekunden.],
  [CPU], [0,1 % eines Kerns], [1 %], [Mittlere CPU der Vorwärm-Unit in diesem Zeitfenster.],
)

Das Bereichs-Overlay öffnet mit Schnellstart in 194 ms und hält dabei im Leerlauf 65 MiB resident bei 0,1 % eines CPU-Kerns, oder in 391 ms bei Bedarf.

Der festgeschriebene Datensatz ist #link("https://github.com/remya-apps/remya-screen-capture/blob/v0.7.1/benchmark/results/0.7.1.json")[`benchmark/results/0.7.1.json`], einschließlich jeder Probe und der SHA-256 des Bundles.

Einrichtung und die übrigen Prüfungen stehen auf der Seite #link("/docs/screen-capture/development")[Entwicklung].
