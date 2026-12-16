#import "/components.typ": *

#title[Benchmark]

Der Release-Benchmark misst, wie schnell Launcher sich öffnet und was der vorgewärmte Prozess im Leerlauf kostet. Ein Release wird nur veröffentlicht, wenn das installierte Bundle besteht. Die Zeile Performance in der README ist dieses Ergebnis.

= Warum

Launcher kann bei Bedarf starten oder resident bleiben, sodass der nächste Tastendruck ein bereits warmes Fenster öffnet. Beide Modi müssen schnell bleiben, und der residente Prozess muss klein bleiben, weil er die ganze Sitzung über läuft. Die Prüfung nutzt das echte Overlay auf Hyprland. Sie ist kein Widget-Test.

= So wird gemessen

`benchmark/run.py` im Launcher-Repository legt die Grenzen fest. Der Zeit- und Abtastcode wird geteilt und liegt in Remy'a Core unter `tool/benchmark/`. Das Skript misst `~/.local/bin/remya_launcher` aus dem installierten Release.

Der Start ist der Median von 10 Öffnungen nach einem verworfenen Aufwärmen. Die Zeitmessung beginnt, bevor der Befehl gestartet wird, und endet, wenn das Launcher-Fenster Flutter-Inhalt in der endgültigen Größe committet hat. Dieser Zeitpunkt wird aus dem Wayland-Protokoll-Log (`WAYLAND_DEBUG`) gelesen, daher ist die spätere Präsentationsverzögerung des Compositors nicht enthalten. Eine Ebene zählt erst, nachdem ihr Elternfenster gemappt ist und die Flutter-Subsurface einen Puffer der konfigurierten Größe hat. Das erste transparente Elternfenster von GTK und ein Puffer, der noch die alte Größe hat, stoppen die Zeitmessung nicht.

- *Bei Bedarf* führt `remya_launcher --toggle` mit ausgeschaltetem Schnellstart aus. Jedes Öffnen ist ein neuer Prozess.
- *Resident* ist derselbe Befehl mit eingeschaltetem Schnellstart. Ein vorgewärmter Prozess antwortet, und das Fenster wird mit einem weiteren `--toggle` geschlossen.
- *Arbeitsspeicher* ist der Median der PSS dieses vorgewärmten Prozesses und seiner Kindprozesse über 60 Leerlaufsekunden, gemessen nach drei Öffnungen und Schließungen.
- *CPU* ist die mittlere CPU der cgroup `top.remya.launcher.gui.service` im selben Zeitfenster, als Prozent eines Kerns.

Der Lauf schaltet die Einstellung `resident-startup` um und stellt sie sowie die Vorwärm-Unit wieder her, wenn er fertig ist. Schließe Launcher, bevor du startest. Die Fenster öffnen und schließen sich mehrere Minuten lang, also lass Tastatur und Zeiger in Ruhe.

Führe es am Netz aus, in der üblichen Hyprland-Sitzung, mit den üblichen Displays und ohne Build oder andere schwere Arbeit. Vergleiche Ergebnisse nur zwischen Läufen mit denselben Displays.

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.3.0

Gemessen am 2026-12-16 auf einem Intel Core Ultra 7 255H mit 3 Displays. Der Lauf hat bestanden. Jede Startzahl ist der Median von 10 Öffnungen.

#table(
  columns: 4,
  table.header([Kennzahl], [Ergebnis], [Grenze], [Bedeutung]),
  [Bei Bedarf], [455 ms], [600 ms], [Bei jedem Öffnen ein neuer Prozess, Schnellstart aus.],
  [Resident], [106 ms], [150 ms], [Der vorgewärmte Prozess antwortet.],
  [Arbeitsspeicher], [136 MiB], [170 MiB], [Median der PSS der vorgewärmten App über 60 Leerlaufsekunden.],
  [CPU], [0,1 % eines Kerns], [1 %], [Mittlere CPU der Vorwärm-Unit in diesem Zeitfenster.],
)

Launcher öffnet mit Schnellstart in 106 ms und hält dabei im Leerlauf 136 MiB resident bei 0,1 % eines CPU-Kerns, oder in 455 ms bei Bedarf.

Der festgeschriebene Datensatz ist #link("https://github.com/remya-apps/remya-launcher/blob/v0.3.0/benchmark/results/0.3.0.json")[`benchmark/results/0.3.0.json`], einschließlich jeder Probe und der SHA-256 des Bundles.

Einrichtung und die übrigen Prüfungen stehen auf der Seite #link("/docs/launcher/development")[Entwicklung].
