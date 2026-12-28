#import "/components.typ": *

#title[Konfiguration & Interna]

= Einstellungsseiten

Für `remya_launcher --settings <page>` registrierte Seiten (auch unter *Settings → Remy'a-Apps* angezeigt):

#table(
  columns: 2,
  table.header([Seiten-ID], [Optionen]),
  [`startup`], [Startmodus: *Bei Bedarf* (Beim Schließen beenden) oder *Schnellstart* (residentes Hintergrundfenster).],
  [`shortcuts`], [Desktop-Tastenkürzel für Umschalten, Zwischenablage und Zeichen sowie Überschreibungen der Tastenkürzel innerhalb der App.],
  [`language`], [Gemeinsame Oberflächensprache. Dieselbe Wahl gilt für jede Remy'a-App.],
  [`clipboard`], [Verlauf aktivieren, maximale nicht angeheftete Einträge (1–5000), Aufbewahrungstage (1–365).],
  [`emoji`], [`Ctrl+Enter`-Einfügen in das vorherige Hyprland-Fenster; Liste zuletzt verwendeter Emojis.],
  [`files-search`], [Such-Wurzelverzeichnisse und Ausschlüsse.],
  [`files-history`], [Externe Verlaufsanbieter (lokal, XBEL, `zoxide`, `memy`).],
  [`files-preview`], [Byte-Limits für die Vorschau.],
  [`files-actions`], [Eigene Befehle für Editor, Terminal und Dateimanager.],
  [`web`], [Aktivierte Browserprofile und Standardsuchmaschine.],
  [`apps`, `hidden-apps`], [App-Liste und ausgeblendete Apps.],
  [`material-theme`], [Gemeinsames Material-Design, synchronisiert über Core.],
)

= systemd-Benutzerdienste

#table(
  columns: 2,
  table.header([Unit], [Aufgabe]),
  [`top.remya.launcher.apps.service`], [Hintergrund-Index installierter Apps.],
  [`top.remya.launcher.clipboard.service`], [Wayland-Zwischenablage-Überwachung (`remya-launcher-clipboard`).],
  [`top.remya.launcher.gui.service`], [Vorgewärmte residente GUI (`--background`) für sofortiges Einblenden, gesteuert über die Einstellung `resident-startup`.],
)

= Zwischenablage-Daemon

- *Speicherung*: SQLite unter `$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3`.
- *Grenzwerte*: standardmäßig 500 nicht angeheftete Einträge, 30 Tage (angeheftete ausgenommen); Auswahlen bis 64 MiB; dekodierte Bilder bis 24 MP (PNG, JPEG, WebP, GIF, BMP); Bilder über 20 MB behalten ein Vorschaubild.
- *Vertrauliche Einträge*: werden bis zu 45 Sekunden im Arbeitsspeicher maskiert und niemals auf den Datenträger geschrieben.
- *Richtlinien-Synchronisierung*: liest Einstellungen über D-Bus (`top.remya.Core1`) von Core; Aufzeichnung und Bereinigung pausieren, wenn Core nicht erreichbar ist oder ungültige Einstellungen liefert.
- *Bekannte Einschränkung*: `wlr-data-control` meldet die Quellanwendung nicht, daher lassen sich App-Kennzeichnungen und Ausschlusslisten nicht zuverlässig umsetzen.

= Such-Backends

- *Dateien*: die Inhaltssuche nutzt `ripgrep`; die Aktion *Datei kopieren* nutzt `wl-copy` aus `wl-clipboard`.
- *Web*: lokaler Index von Firefox- und Chromium-Verlauf sowie Lesezeichen (mit dauerhaften Favicons), nur für ausdrücklich gewählte Profile erstellt.
- *Taschenrechner*: `fend-core` mit chemischen Berechnungen zu molarer Masse und Konzentration, gruppierten und natürlichsprachlichen Daten sowie EZB-Kursen, die einmal pro Sitzung aktualisiert werden, wenn sie fehlen oder veraltet sind. Ein angehefteter Berechnungstyp und angeheftete Verlaufseinträge werden mit dem Verlauf gespeichert.
- *Zeichen*: Offline-Emoji-18.0-Daten in 7 Sprachen. Der Symbolkatalog wird im selben Schema erzeugt und nutzt dieselbe Suche. Symbole indexieren außerdem Unicode-NamesList-Aliase, Typst- und Julia/LaTeX-Namen sowie kuratierte Alltagssynonyme. Ein exaktes Symbolschlüsselwort steht über teilweisen Emoji-Treffern.

= Suchrangfolge

Apps, Dateien und Web laufen als getrennte Prozesse, teilen aber eine Bewertungsfunktion (die Crate `remya_launcher_core`), sodass ihre Punktzahlen direkt vergleichbar sind und die GUI nur zusammenführt und sortiert. Hintergrund und Verhalten für Nutzer stehen unter #link("/docs/launcher/search#how-results-are-ranked")[Wie Ergebnisse eingeordnet werden].

#raw("score = prior × quality × (1 + 0.6 × habit + 1.5 × affinity)", block: true)

#table(
  columns: 2,
  table.header([Signal], [Definition]),
  [`prior`], [App 1.0, Seite 0.9, Datei 0.9. Eine Datei ohne `habit` und ohne `affinity` wird zusätzlich mit 0.8 multipliziert.],
  [`quality`], [Texttreffer von 0 bis 1. Null bedeutet kein Treffer, unabhängig vom Verlauf.],
  [`habit`], [`F / (F + k)`, wobei `F` Nutzungen mit einer Halbwertszeit von 14 Tagen summiert und `k` 5 für Apps, 8 für Seiten und Dateien ist. Angeheftete Einträge erhalten mindestens 0.5.],
  [`affinity`], [`n² / (n² + 4)`, wobei `n` frühere Wahlen mit einer Halbwertszeit von 30 Tagen summiert: Gewicht 1 bei derselben Suchanfrage, sonst das Längenverhältnis, wenn die gespeicherte Anfrage mit der aktuellen beginnt. Das Quadrat hält eine einzelne Wahl schwach (0.2), während vier Wahlen 0.8 erreichen.],
)

== Trefferqualität

#table(
  columns: 2,
  table.header([Treffer], [Qualität]),
  [Exakt], [1.00],
  [Präfix], [0.90 + 0.05 × Länge der Anfrage ÷ Länge des Feldes],
  [Anfang eines späteren Wortes], [0.82],
  [Initialen, Präfix (2+ Zeichen)], [0.80],
  [Initialen, enthalten (2+ Zeichen)], [0.55],
  [Teilzeichenkette (2+ Zeichen)], [0.50],
  [Kompakte Teilfolge (3+ Zeichen, Spanne höchstens das Doppelte der Anfrage)], [0.30],
)

Das am höchsten gewichtete Feld gewinnt. Anfragen mit mehreren Wörtern nutzen das Bessere aus der ganzen Phrase und 0.95 × dem Mittel über die Wörter, wobei jedes Wort passen muss.

== Pro Quelle

- *Apps*: Name 1.0, englischer Name 0.98, vollständiges Pinyin 0.88, Befehl und Desktop-ID 0.75 (nur literale Treffer), Pinyin-Initialen 0.70, generischer Name 0.65, Schlüsselwörter 0.60, Kommentar 0.40. Nutzungen zählen innerhalb des konfigurierten Fensters für häufige Apps.
- *Dateien*: Kandidaten sind ein paralleler Durchlauf der Suchwurzeln plus Verlauf, angeheftete Einträge und Orte, dedupliziert über den kanonischen Pfad. Verlaufseinträge dürfen außerhalb der Wurzeln liegen, müssen aber die Ausschlüsse bestehen. Ein Anfragewort, das nur einen übergeordneten Ordner trifft, hat Qualität 0.25. Bis zu vier Ebenen unter einem genutzten Ordner erben Einträge 0.4 × dessen `habit`. Ein Durchlauf stoppt nach 1,000,000 Einträgen oder 3 Sekunden (0.6 Sekunden in Alle); Verlaufskandidaten kommen zuerst zurück. Externe Punktzahlen erfordern `zoxide` 0.9+ oder `memy` 1.0+.
- *Web*: erstes Host-Label 0.97, letztes Pfadsegment 0.90, Titel 0.88, andere Pfadsegmente 0.82, Lesezeichenordner 0.60, Query-String und Fragment 0.20; Treffer in Titel und Adresse zugleich addieren 0.04, und Suchergebnisseiten werden mit 0.5 multipliziert. `F` sind bis zu 50 Besuche, abklingend vom letzten Besuch, plus 3 pro abgeklungenem Öffnen aus Launcher, plus 2 bei einem Lesezeichen. Der Index hält die letzten 90 Tage Verlauf (bis zu 30,000 URLs pro Profil). Er wird alle 60 Sekunden geprüft, solange der Web-Dienst läuft; unveränderte Quellen werden übersprungen und nur geänderte Zeilen geschrieben. Hält Chromium seine Verlaufsdatenbank gesperrt, liest Launcher einen temporären Snapshot (Datenbanken bis 256 MiB).

== Zusammenführen in Alle

Die GUI veröffentlicht, sobald alle Quellen geantwortet haben, oder nach 200 ms ohne Dateien und Web, wenn Apps bereit ist. Auf Apps wartet sie höchstens 1 Sekunde. Langsamere Ergebnisse werden ergänzt, ohne die erste Zeile zu verdrängen. Datei- und Seitenpunktzahlen unter 0.25 fallen weg, und 12 Ergebnisse bleiben.

== Gespeicherte Wahlen

Jede Quelle behält ihre eigenen Wahlen unter demselben Benutzer: Apps und Dateien bis zu 365 Tage, Web bis zu 90 Tage, höchstens 2,048 je Quelle. Dateien zeichnen Wahlen nur auf, solange *Dateiverlauf* und *Lokale Starts aufzeichnen* an sind. Wahlen in privaten Fenstern werden nicht gespeichert.

= Abhängigkeiten

- *Erforderlich*: Remy'a Core `v0.7.0`, `gtk-layer-shell`, `inter-font`.
- *Optional*: `ripgrep`, `wl-clipboard`.

= Tech-Stack

Flutter 3.50.2 · Rust 2024 · SQLite · gtk-layer-shell. Lizenziert unter PolyForm Noncommercial 1.0.0.

Das Bauen aus dem Quellcode steht unter #link("/docs/launcher/development")[Entwicklung].

Quellcode: #link("https://github.com/remya-apps/remya-launcher")[remya-apps/remya-launcher].
