#import "/components.typ": *

#title[Entwicklung]

Wie das Screen-Capture-Repository aufgebaut ist, was du zum Bauen brauchst und welche Prüfungen du ausführst. Einstellungen und die Aufnahme-Pipeline stehen unter #link("/docs/screen-capture/internals")[Konfiguration & Interna]. Unterbefehle stehen unter #link("/docs/screen-capture/cli")[Befehlszeile]. Die Release-Messung ist der #link("/docs/screen-capture/benchmark")[Benchmark].

= Stack

- *Flutter* ist mit FVM auf 3.50.2 festgelegt, und die UI ist Material Design 3 Expressive (`material_ui`).
- *Rust* ist die Edition 2024, in einem Cargo-Workspace an der Repository-Wurzel, auf dem Kanal aus `rust-toolchain.toml`.
- *`flutter_rust_bridge` 2.13.0* stellt die Crates `capture` und `ocr` bereit. `capture` übernimmt Wayland-Frame-Aufnahme, PNG-Kodierung, QR-Dekodierung und Scroll-Zusammenfügungen. `ocr` führt PP-OCRv6 offline aus. Generierten Bridge-Code bearbeitest du nicht von Hand.
- *GTK und `gtk-layer-shell`* übernehmen die Overlays je Monitor, schwebende Werkzeugleisten sowie die dekorationslosen Editor- und Einstellungsfenster.
- Die Aufnahme nutzt GPU Screen Recorder. Der Videoeditor nutzt `libmpv` über `media_kit` für die Vorschau und FFmpeg für Vorschaubilder und den Export.
- *Remy'a Core* wird als `top.remya.Core1` über `remya_client` und `remya_ui` erreicht, für das gemeinsame Design, die Schriftarten, die Oberflächensprache und die Einstellungen von Screen Capture.

#raw("Flutter UI (overlays, editors, ruler, settings)\n        │  flutter_rust_bridge 2.13.0\nRust workspace\n  capture    Wayland frames, PNG, QR, scrolling stitches\n  ocr        offline PP-OCRv6\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, language, preferences", block: true)

= Repository

- `lib/main.dart` und `lib/app.dart` verteilen Unterbefehle, starten den residenten Prozess und wenden das Design an.
- `lib/features/` enthält `screenshot`, `image_editor`, `text_recognition`, `recording`, `video_editor`, `color_picker`, `ruler`, `settings` und `capture_controls`.
- `lib/src/rust/` enthält `capture`, `ocr` und `core`. `lib/src/rust_bridge/` ist die erzeugte Dart-Seite.
- `linux/` ist der native Runner und die Desktop-Paketierung, einschließlich `remya-screen-capture.json`.
- `showcase/` zeichnet die README-Abbildungen. Siehe `showcase/README.md`.
- `benchmark/run.py` ist der Release-Benchmark. `tool/install.py` installiert das Bundle.

= Einrichtung

- FVM, mit dem Flutter-SDK, das in `.fvmrc` festgelegt ist.
- Rust über `rustup`.
- Ein benachbartes Checkout `../remya-core` auf Core `v0.7.0` während der Entwicklung, für `remya_client` und `remya_ui`. Ein Release-Bundle braucht es nicht.
- Remy'a Core installiert und für eine echte Sitzung laufend.

#table(
  columns: 2,
  table.header([Pakete], [Verwendung]),
  [`grim`, `wl-clipboard`], [Ein Wayland-Aufnahme-Fallback und die Zwischenablage.],
  [`gtk-layer-shell`, `wayland`, `wayland-protocols`], [Overlays und der native Runner.],
  [`fontconfig`], [Die Schriftliste des Editors.],
  [`gpu-screen-recorder`], [Hardware-Bildschirmaufnahme.],
  [`ffmpeg`, `mpv`, `libepoxy`], [Vorschau, Zeitachsen-Vorschaubilder und Export.],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

Nach einer Änderung der Bridge-API regenerierst du mit Codegen 2.13.0 und formatierst dann beide Seiten:

#raw("flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\ncargo fmt --all\nfvm dart format lib/src/rust_bridge", block: true, lang: "fish")

= Prüfungen

Debug- und Release-Builds von Flutter teilen sich flüchtige native Engine-Dateien, führe sie daher nacheinander aus.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` warnt, wenn eine Rust- oder Dart-Datei 800 Zeilen überschreitet. Eine bestandene Testsuite zeigt nicht, dass ein Overlay auf dem richtigen Monitor gelandet ist. Prüfe das geänderte Tastenkürzel in einer laufenden Hyprland-Sitzung.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

Der Benchmark öffnet das Bereichs-Overlay auf jedem Display, wiederholt, und schaltet den Schnellstart um. Er stellt die Einstellung und die Vorwärm-Unit danach wieder her. Sieh dir #link("/docs/screen-capture/benchmark")[Benchmark] an, bevor du ihn auf einem Rechner ausführst, den du gerade benutzt.
