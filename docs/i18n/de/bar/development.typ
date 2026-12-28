#import "/components.typ": *

#title[Entwicklung]

Wie das Bar-Repository aufgebaut ist, was du zum Bauen brauchst und welche Prüfungen du ausführst. Laufzeitdateien und die Befehlszeile stehen unter #link("/docs/bar/internals")[Konfiguration & Interna] und #link("/docs/bar/cli")[Befehlszeile]. Die Release-Messung ist der #link("/docs/bar/benchmark")[Benchmark].

= Stack

- *Flutter* ist mit FVM auf 3.47.9 festgelegt, und die UI ist Material Design 3 Expressive (`material_ui`). Flutter 3.50.2 kann beim Darstellen eines Wayland-Frames mit Mesa EGL abstürzen. Erhöhe die festgelegte Version nicht, bevor #link("https://github.com/remya-apps/remya-bar/blob/v0.7.0/test/bar_window_smoke.py")[`test/bar_window_smoke.py`] auf einer laufenden Hyprland-Sitzung ausgeführt wurde.
- *Rust* ist die Edition 2024, in einem Cargo-Workspace an der Repository-Wurzel, auf dem Kanal aus `rust-toolchain.toml`.
- *`flutter_rust_bridge` 2.13.0* verbindet zwei handgeschriebene Crates mit Flutter: `remya_bar_hyprland` (Hyprland-IPC) und `remya_bar_system` (zwischengespeichertes `/proc`, sysfs, GPU und MPRIS). Generierten Bridge-Code bearbeitest du nicht von Hand.
- *GTK und `gtk-layer-shell`* übernehmen die Leistenfenster je Monitor, die schwebenden `BarPopup`-Hosts und das eigenständige `--settings`-Fenster. Die Layer-Shell-Bibliothek ist LGPL und bleibt dynamisch gelinkt.
- *Remy'a Core* wird über den Sitzungsbus als `top.remya.Core1` erreicht, durch `remya_client` und `remya_ui`. Core speichert das gemeinsame Design und die Einstellungen von Bar. Eine Flutter-Engine zeichnet jeden Monitor, die Pop-ups und das Einstellungsfenster.

#raw("Flutter UI (bars, popups, settings)\n        │  flutter_rust_bridge\nRust workspace\n  hyprland   Hyprland socket IPC and events\n  system     /proc, sysfs, GPU, MPRIS, tray\n        │  D-Bus top.remya.Core1\nremyad     theme, preferences, Google account", block: true)

= Repository

- `lib/main.dart` und `lib/app.dart` starten den Prozess und setzen das Wurzel-Widget zusammen.
- `lib/features/<feature>/` hält UI, Zustand und Datenzugriff jedes Features zusammen. Zu den Features gehören Arbeitsbereiche, Ablage, Wetter, Zeit, Benachrichtigungen, Tray, Ressourcen und die Seitenleiste.
- `lib/src/rust/` enthält die Crates: `hyprland`, `system`, eine leere `core`-Crate und die erzeugten Bridge-Crates.
- `linux/` ist der native GTK-Runner, die Layer-Shell-Einrichtung und die Paketierung.
- `linux/packaging/remya-bar.json` ist das Einstellungsschema, das Core installiert.
- `showcase/` zeichnet die README-Abbildungen aus echten Widgets. Siehe `showcase/README.md`.
- `benchmark/run.py` ist der Release-Benchmark. `tool/install.py` installiert das Bundle und die systemd-Benutzereinheit.
- `assets/icons/` enthält das App-Icon und die Feature-Icons.

= Einrichtung

- FVM, mit dem Flutter-SDK, das in `.fvmrc` festgelegt ist.
- Rust über `rustup`, damit die Toolchain-Datei des Workspace gilt.
- Ein benachbartes Checkout `../remya-core` während der Entwicklung. Es liefert `packages/remya_client`, `packages/remya_ui` und `packages/remya_file_icons`. Ein kompiliertes Release-Bundle braucht dieses Checkout nicht.
- Remy'a Core installiert und für eine echte Sitzung laufend (`top.remya.Core1`-Aktivierung und `top.remya.core.service`).

Arch-Pakete zum Bauen und Ausführen:

#table(
  columns: 2,
  table.header([Pakete], [Verwendung]),
  [`gtk-layer-shell`, `wayland`, `libxkbcommon`, `wayland-protocols`], [Layer-Shell-Surfaces, Eingabe und `wayland-scanner`.],
  [`sqlite`], [Benachrichtigungsverlauf.],
  [`wl-clipboard`], [Optional. Kopieren und Einfügen in der Ablage, einschließlich Zwischenablagebildern.],
  [`inter-font`, `noto-fonts-cjk`], [UI-Schrift und CJK-Fallback. CJK ist zur Bauzeit optional.],
  [`networkmanager`, `bluez`], [Netzwerk- und Bluetooth-Schalter der Schnelleinstellungen.],
  [`nvidia-utils`], [Optional. `libnvidia-ml.so.1` für NVIDIA-GPU-Werte.],
  [`codexbar-cli`], [Optional. Das Binary `codexbar` für das KI-Kontingent.],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

Nach einer Änderung der Bridge-API regenerierst du beide Bridges mit `flutter_rust_bridge_codegen` 2.13.0 und `cargo-expand` auf `PATH`. Verwende das FVM-Flutter-SDK:

#raw("PATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\nPATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.system.yaml\nfvm dart format lib/src/rust/hyprland_bridge lib/src/rust/system_bridge\ncargo fmt --all", block: true, lang: "fish")

= Prüfungen

Führe die Prüfungen aus, die zur Änderung passen. Debug- und Release-Builds von Flutter teilen sich flüchtige native Engine-Dateien, führe sie daher nicht gleichzeitig aus.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug\ncmake --build build/linux/x64/debug --target bar_lifecycle_test\nbuild/linux/x64/debug/bundle/bar_lifecycle_test\npython test/bar_window_smoke.py", block: true, lang: "fish")

`bar_lifecycle_test` deckt die Lebensdauer nativer Fenster ab. `bar_window_smoke.py` braucht eine laufende Hyprland-Sitzung und prüft die Layer-Surface. `python tool/check_source_length.py` warnt, wenn eine Rust- oder Dart-Datei 800 Zeilen überschreitet.

Eine Release-Installation ist:

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`tool/install.py` installiert unter deinem XDG-Datenverzeichnis, aktiviert `top.remya.bar.service` für die grafische Sitzung und startet sie neu. Auf einem Rechner, auf dem diese Unit deine tägliche Leiste ist, beendest du nur die zusätzlichen Entwicklungsprozesse, die du gestartet hast.
