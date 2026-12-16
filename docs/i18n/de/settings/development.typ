#import "/components.typ": *

#title[Entwicklung]

Wie das Settings-Repository aufgebaut ist und welche Prüfungen du ausführst. Was das Fenster zur Laufzeit tut, steht unter #link("/docs/settings/internals")[Interna]. Flags stehen unter #link("/docs/settings/cli")[Befehlszeile].

= Was dieser Prozess ist

Settings ist ein schließbarer Flutter-Client von #link("/docs/core")[Remy'a Core]. Das Schließen des Fensters beendet den Prozess und gibt die Engine frei. Es stoppt `remyad` nicht. Die Navigation kommt aus `Get("catalog")`, Seiteninhalte aus `Get("page:<id>")` und die Suche aus dem `Search` von Core. Settings behält keine eigene Kopie des Katalogs.

Das einzige prozessinterne Rust ist der Kameravorschau-Wrapper unter `lib/src/rust/camera_preview/`, verbunden über `flutter_rust_bridge` 2.13.0. Generierter Code liegt in `lib/src/rust/camera_bridge/` und wird neu erzeugt, nicht bearbeitet. Alles Weitere, einschließlich der Systemschreibvorgänge, bleibt in Core. Eine Anfrage von Bar oder einem anderen überwiegend lesenden Client darf nicht der Auslöser für eine Autorisierungsabfrage sein. Settings ist der Client, der fragt.

Einstellungen, die zu Bar, Launcher oder Screen Capture gehören, werden hier nicht bearbeitet. Die Seite Remy'a-Apps listet ihre Registrierungen und öffnet das eigene Einstellungsfenster jeder App.

= Repository

#raw("Cargo.toml                         Rust workspace\nlib/main.dart, lib/app.dart         startup, composition, theme\nlib/features/<feature>/             one feature's UI, state and data\nlib/src/rust/camera_preview/        camera preview wrapper\nlib/src/rust/camera_bridge/         generated Dart bridge\nassets/                             icons and license notices\nlinux/                              GTK runner and packaging templates\ndocs/                               GUI client notes\ntest/                               controllers, widgets, catalog loader\ntool/                               installer and Rust notice generator", block: true)

= Einrichtung

- FVM, mit dem Flutter-SDK, das in `.fvmrc` festgelegt ist.
- Rust über `rustup`, mit rustfmt und Clippy aus `rust-toolchain.toml`.
- Ein benachbartes Checkout `../remya-core` auf der Revision, die `.github/workflows/linux.yml` festlegt, für `remya_client`, `remya_ui` und die Kamera-Crate.
- Linux-Build-Werkzeuge für Flutter: Clang, CMake, Ninja, pkg-config und GTK 3.
- Die Kameravorschau linkt dynamisch gegen PipeWire und GStreamer 1.28 oder neuer, mit den Basis-Plugins.
- Ein installiertes Core für die D-Bus-Aktivierung und die Systemintegrationen. Die GUI liefert sie nicht mit.

#raw("fvm install\nfvm flutter pub get\nfvm flutter run -d linux", block: true, lang: "fish")

= Prüfungen

Wähle die Prüfungen, die zur Änderung passen. Behalte einen gezielten Test für Logik, die nicht offensichtlich ist, und prüfe die betroffene Seite auf dem Desktop. Analyse und ein bestandener Widget-Test zeigen nicht, dass eine Icon-Glyphe dargestellt wurde. Nach einer Icon-Änderung löschst du die erzeugten Dateien `release_bundle_linux-x64_assets.stamp` unter `.dart_tool/flutter_build/`, bevor du neu baust, damit die gebündelte Icon-Schrift die neue Glyphe enthält, und siehst dir dann das installierte Fenster an.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\nfvm flutter build linux --debug", block: true, lang: "fish")

Debug- und Release-Builds teilen sich flüchtige native Engine-Dateien, führe sie daher nacheinander aus. Nach einer Änderung einer Rust-Abhängigkeit aktualisierst du die gebündelten Hinweise:

#raw("python tool/generate_rust_notices.py", block: true, lang: "fish")

Eine Release-Installation schreibt das Bundle, den Befehl `remya_settings`, den Desktop-Eintrag und das Icon. Sie weigert sich, eine laufende Kopie zu ersetzen.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`python tool/check_source_length.py` warnt, wenn eine Rust- oder Dart-Datei 800 Zeilen überschreitet.
