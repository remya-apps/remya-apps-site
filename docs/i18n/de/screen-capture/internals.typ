#import "/components.typ": *

#title[Konfiguration & Interna]

= Einstellungen

Seit `v0.2.0` liegen Aufnahme- und Farbwähler-Einstellungen in Remy'a Core unter `AppPreferences('remya-screen-capture')`. Das Einstellungsfenster (`--settings [page]`) stellt folgende Seiten bereit:

#table(
  columns: 2,
  table.header([Seiten-ID], [Schlüssel]),
  [`screenshot`], [Muster für den gespeicherten Dateinamen (`fileName`, Standard `Screenshot_{date}_{time}`, höchstens 200 Zeichen, kein `/`).],
  [`recording`], [Standard-Schalter für Systemton, Mikrofon und Mauszeigeraufnahme. Das Eingabegerät wird in der Einrichtungsleiste der Aufnahme gewählt.],
  [`color-picker`], [Auswahlaktion (`copyAndOpen`, `copyOnly`, `openOnly`), Standardformat, Liste aktivierter Formate, Großschreibung, Verlaufsgröße (0–128).],
  [`text-recognition`], [Aktion (`copyAndShow`, `copyOnly`, `openOnly`), Layout (`auto`, `lines`, `paragraph`, `code`), Symbolwiederherstellung, Modell (`tiny`, `small`, `medium`) und Downloadquelle.],
  [`startup`], [Startmodus (`resident-startup`-Boolean, Standard `true`), steuert, ob `top.remya.screen_capture.gui.service` im Hintergrund vorgewärmt bleibt.],
  [`language`], [Gemeinsame Oberflächensprache (20 Sprachen, Standard Systemsprache). Die Wahl gilt über #link("/docs/core")[Remy'a Core] für jede Remy'a-App.],
  [`material-theme`], [Gemeinsames Material-Design, synchronisiert über #link("/docs/core")[Remy'a Core].],
)

= Aufnahme-Pipeline

- *Einfrieren beim Start*: jeder Ausgang wird mit Wayland-Screencopy in gemeinsamen Speicher aufgenommen, bei einem Fehlschlag der ganzen Charge mit `grim` als Fallback, und ohne PNG-Umweg angezeigt, sodass flüchtige UI mit scharfen Multi-Output-Vorschauen erfasst wird.
- *Scroll-Aufnahme*: automatisches Scrollen über `zwlr_virtual_pointer_v1` oder Beobachtung, während der Nutzer scrollt. PNG-Zusammenfügung erfolgt in Rust. Nur-Hover-Änderungen und Rückwärtsscrolls werden nicht doppelt angehängt.
- *QR-Scan*: QR-Code-Dekodierung in Rust mittels `rqrr`.
- *Texterkennung*: Offline-PP-OCRv6 in der Rust-Crate `ocr`. Fast deckt 49 Sprachen ab und lässt Japanisch aus. Balanced und Accurate decken 50 Sprachen ab. Modelldateien liegen in `$XDG_DATA_HOME/remya-screen-capture/ocr`.
- *Farbproben*: eingefrorene Frames für den Farbwähler werden in Rust nach RGBA8 dekodiert.
- *Aufnahme*: GPU-Screen-Recorder-Backend. Die Einrichtungsleiste listet Mikrofoneingänge, solange Mikrofonton an ist.
- *Bildschirmlineal*: Einrasten an Kanten auf einem Ausgang, angegeben in logischen Pixeln (geteilt durch die Ausgangsskalierung) oder physischen Pixeln.
- *Videoeditor*: `libmpv` für bildgenaue Vorschau und `ffmpeg` für Zuschnitt und Export.
- *Zwischenablage*: Wayland-Zwischenablage über `wl-clipboard`.

= Abhängigkeiten

#table(
  columns: 2,
  table.header([Zweck], [Arch-Pakete]),
  [Screenshots, Zwischenablage, UI], [`grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `wayland-protocols`, `inter-font`, `fontconfig`],
  [Aufnahme und Videoeditor], [`gpu-screen-recorder`, `ffmpeg`, `mpv`, `libepoxy`],
)

= Hintergrunddienst

Eine optionale Benutzereinheit `top.remya.screen_capture.gui.service` hält einen vorgewärmten Prozess aktiv (`--background`), damit Overlays sofort erscheinen. Sie ist standardmäßig aktiviert und berücksichtigt die Einstellung `resident-startup` auf der Einstellungsseite `startup`.

= Tech-Stack

Flutter 3.50.2 · Rust 2024 · GPU Screen Recorder · libmpv · FFmpeg. Lizenziert unter PolyForm Noncommercial 1.0.0.

Das Bauen aus dem Quellcode, einschließlich der Bridge-Regenerierung, steht unter #link("/docs/screen-capture/development")[Entwicklung].

Quellcode: #link("https://github.com/remya-apps/remya-screen-capture")[remya-apps/remya-screen-capture].
