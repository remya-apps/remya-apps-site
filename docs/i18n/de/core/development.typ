#import "/components.typ": *

#title[Entwicklung]

Wie du Core baust und welche Prüfungen du ausführst. Die Bestandteile des Projekts stehen unter #link("/docs/core/architecture")[Architektur]. Die beiden Messungen stehen unter #link("/docs/core/benchmark")[Benchmark].

= Was du baust

Core ist ein Flutter-freier Daemon plus ein kompilierter Dart-Befehl. `cargo build --release` erzeugt `remyad` und `remya-core-update`. `fvm dart compile exe tool/remya_cli.dart` erzeugt `remya`. Das Release-Archiv enthält diese drei Binärdateien, die D-Bus-Aktivierungsvorlage, die Polkit-Regel des Updaters, die Lizenz und die Dokumentationsquellen. Es enthält keine GUI.

Anwendungen hängen von den Dart-Paketen in `packages/` ab: `remya_client` (ohne Flutter), `remya_ui` (Design und Einstellungssteuerelemente) und `remya_file_icons` (Datei- und Ordnersymbole). Während der Entwicklung sind diese Pakete Pfadabhängigkeiten. Eine veröffentlichte App pinnt ein Core-Tag.

Lege die Einstellungslogik einer einzelnen Anwendung nicht in den Daemon. Eine App fügt Schlüssel zu ihrer eigenen Registrierung unter `remya/apps/<id>.json` hinzu.

= Einrichtung

- Rust über `rustup`, auf dem Kanal aus `rust-toolchain.toml`.
- FVM, mit dem Dart-SDK, das in `.fvmrc` festgelegt ist, für `remya` und die Pakete.
- Eine normale Benutzersitzung. Der Daemon ist nicht root. Privilegierte Arbeit läuft über den separaten Updater, und erst nachdem Settings einmal autorisiert wurde.

Debug-Läufe, die mit `--debug-root <repo>` gestartet werden, lesen `<repo>/config/…`. Ein normaler Lauf nutzt `$XDG_CONFIG_HOME/remya/`.

= NixOS

Die Entwicklungsshell, ein privater D-Bus-Smoke-Test und das Ausführen von Core neben den Apps in einer Hyprland-VM sind in #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/nixos-debug.md")[NixOS-Debugging] beschrieben. Die automatische Helligkeit lässt sich mit `python tests/auto_brightness_smoke.py` prüfen, das einen gefälschten Sensor auf isolierten Bussen nutzt.

= Prüfungen

#raw("(cd packages/remya_client && fvm dart analyze)\n(cd packages/remya_ui && fvm flutter analyze)\n(cd packages/remya_file_icons && fvm flutter analyze && fvm flutter test)\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace", block: true, lang: "fish")

`python tool/check_source_length.py` warnt, wenn eine Rust- oder Dart-Datei 800 Zeilen überschreitet. Tests für Systemschreibvorgänge nutzen eine isolierte XDG-Wurzel und isolierten GSettings-Zustand. Sie dürfen die Hyprland-Konfiguration des Rechners nicht ändern.

Eine Quellinstallation der drei Binärdateien, der Aktivierungsdatei und der Benutzereinheit ist `python tool/install.py` aus einem Release-Build. Der optionale Arch-Updater ist ein separater, ausdrücklicher Schritt: `sudo python tool/install_system_updater.py`. Core zu installieren oder zu aktualisieren installiert keine GUI.
