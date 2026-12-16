#import "/components.typ": *

#title[Benchmark]

Core hat zwei verschiedene Messungen. Die Neulade-Prüfung gehört zu Core selbst. Die Prüfung von Start und residentem Betrieb ist der gemeinsame Code, den Bar, Launcher und Screen Capture für jedes Release ausführen.

= Speicher beim Neuladen

`benchmark/reload_memory.py` sucht nach Arbeitsspeicher, den `remyad` bei jedem Neuladen weiter hinzugewinnt. Ein Daemon, der bei jedem Neuladen wächst, fällt in einer einzelnen Leerlaufprobe nicht auf.

Das Skript baut nichts. Richte es auf einen Release-Build von `remyad` und `remya` (standardmäßig `target/release`). Jeder Lauf startet den Daemon in `dbus-run-session` mit einem temporären Home, sodass er deine echte Konfiguration weder liest noch schreibt. Es wärmt mit einem `remya reload` auf, liest PSS, anonyme PSS und Datei-PSS aus `/proc/<pid>/smaps_rollup`, wiederholt dann `remya reload` und liest erneut.

Der Standard sind 3 Neuladungen nach dem Aufwärmen. Der Lauf schlägt fehl, wenn das PSS-Wachstum 5120 KiB (5 MiB) erreicht. `--trend` gibt stattdessen die Reihe je Neuladen aus, mit 16 Neuladungen und 0,7 Sekunden Abstand. `--json` gibt die Proben für einen Vergleich aus.

#raw("cargo build --release\npython benchmark/reload_memory.py --runs 3", block: true, lang: "fish")

Für diese Prüfung gibt es keine versionierte Ergebnisdatei. Sie ist ein Bestehen oder Fehlschlagen gegen die Wachstumsgrenze, kein veröffentlichtes Leerlaufbudget. GUI-Apps veröffentlichen ihre eigenen Ergebnisse. Siehe #link("/docs/bar/benchmark")[Bar], #link("/docs/launcher/benchmark")[Launcher] und #link("/docs/screen-capture/benchmark")[Screen Capture].

= Gemeinsamer Code für Start und residenten Betrieb

`tool/benchmark/` ist das, was diese Apps einbinden. Es hat zwei Aufgaben:

- *Start.* Ein Wayland-Debug-Log wird ausgewertet, bis die Layer-Surface der App gemappt ist und ihre Flutter-Subsurface einen Puffer der konfigurierten Größe hat. Die Zeitmessung beginnt, bevor der Prozess gestartet wird, und endet bei diesem Commit. Die Präsentationsverzögerung des Compositors ist nicht enthalten. Das erste Öffnen jedes Modus wird verworfen. Die gemeldete Zeit ist der Median der nächsten 10.
- *Residenter Betrieb.* Für eine laufende systemd-Benutzereinheit wird die PSS über den Hauptprozess und seine Kindprozesse summiert (residente Satzgröße, wenn sich ein Kindprozess nicht auslesen lässt). Die CPU ist die `cpu.stat`-Nutzung der cgroup über dasselbe Zeitfenster, so geteilt, dass ein ausgelasteter Kern 100 % ist. Der Lauf schlägt fehl, wenn die Unit mitten in der Probe neu startet.

Das `benchmark/run.py` jeder App wählt den Befehl, die systemd-Unit, die Grenzen und den Zusammenfassungssatz. Ein Release-Kandidat wird ohne ein bestehendes Ergebnis für dieses Bundle nicht veröffentlicht. Methode und aktuelle Zahlen stehen auf der Benchmark-Seite jeder App.
