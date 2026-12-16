#import "/components.typ": *

#title[Entwicklung]

Wie das Launcher-Repository aufgebaut ist, was du zum Bauen brauchst und welche Prüfungen du ausführst. Dienste und Bewertung stehen unter #link("/docs/launcher/internals")[Konfiguration & Interna]. Flags stehen unter #link("/docs/launcher/cli")[Befehlszeile]. Die Release-Messung ist der #link("/docs/launcher/benchmark")[Benchmark].

= Stack

- *Flutter* ist mit FVM auf 3.50.2 festgelegt. Die UI ist Material Design 3 Expressive (`material_ui`). Gemeinsame Steuerelemente kommen aus `remya_ui`, Datei- und Ordnersymbole aus `remya_file_icons`.
- *Rust* ist die Edition 2024, in einem Cargo-Workspace an der Repository-Wurzel, auf dem Kanal aus `rust-toolchain.toml`.
- Die Crate `core` ist das gemeinsame Modell für die Suchbewertung. Sie macht kein I/O und hat keine Abhängigkeiten, sodass App-, Datei- und Web-Bewertungen direkt vergleichbar sind.
- Residente Helfer und Sidecars bei Bedarf sprechen mit Flutter über lokale Unix-Sockets und strukturiertes stdio. `remya-launcher-clipboard` und `remya-launcher-apps` sind systemd-Benutzerdienste. Taschenrechner, Dateien und Web starten, wenn eine Suche sie braucht.
- *GTK und `gtk-layer-shell`* übernehmen das Overlay, die Behandlung der Eingabemethode und das dekorationslose `--settings`-Fenster. Die Layer-Shell-Bibliothek bleibt dynamisch gelinkt.
- *Remy'a Core* wird als `top.remya.Core1` über `remya_client` und `remya_ui` erreicht, für das gemeinsame Design, die Schriftarten und die Einstellungen von Launcher.

#raw("Flutter UI (overlay, previews, settings)\n        │  Unix sockets and stdio\nRust workspace\n  core         ranking model, no I/O\n  apps         resident application index\n  clipboard    resident Wayland clipboard watcher\n  files, web, calculator    on-demand sidecars\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, preferences", block: true)

= Repository

- `lib/main.dart` und `lib/app.dart` werten Flags aus und setzen das Wurzel-Widget zusammen.
- `lib/features/` enthält `launcher`, `apps`, `windows`, `files`, `web`, `clipboard`, `calculator`, `emoji` und `preview`.
- `lib/src/rust/` enthält `core`, `apps`, `clipboard`, `calculator`, `files` und `web`.
- `linux/` ist der GTK-Runner und die Desktop-Metadaten.
- `packaging/aur/` enthält die Arch-Rezepte.
- `showcase/` zeichnet die README-Abbildungen. Siehe `showcase/README.md`.
- `benchmark/run.py` ist der Release-Benchmark. `tool/install.py` installiert das Bundle und die Benutzerdienste.

= Einrichtung

- FVM, mit dem Flutter-SDK, das in `.fvmrc` festgelegt ist.
- Rust über `rustup`.
- Ein benachbartes Checkout `../remya-core` während der Entwicklung, für `remya_client`, `remya_ui` und `remya_file_icons`. Ein Release-Bundle braucht es nicht.
- Remy'a Core installiert und für eine echte Sitzung laufend.

#table(
  columns: 2,
  table.header([Pakete], [Verwendung]),
  [`gtk3`, `gtk-layer-shell`, `wayland`, `libxkbcommon`, `fontconfig`], [Das Overlay, der GTK-Runner, Eingabe und Schriftarten.],
  [`ripgrep`], [Suche im Dateiinhalt.],
  [`wl-clipboard`], [Eine Datei oder Text aus einem Ergebnis kopieren.],
  [`clang`, `cmake`, `ninja`, `python`], [Der native Runner und `tool/install.py`.],
  [`inter-font`, `ttf-jetbrains-mono`, `noto-fonts-emoji`, `noto-fonts-cjk`], [Optionale Vorgaben für Anzeige, Monospace, Emoji und CJK.],
)

#raw("fvm install\nfvm flutter pub get --enforce-lockfile", block: true, lang: "fish")

= Prüfungen

Debug- und Release-Builds von Flutter teilen sich flüchtige native Engine-Dateien, führe sie daher nacheinander aus.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\npython -m unittest tool.test_install\n\ncargo fmt --all -- --check\ncargo clippy --locked --workspace --all-targets -- -D warnings\ncargo test --locked --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` warnt, wenn eine Rust- oder Dart-Datei 800 Zeilen überschreitet. Das installierte Desktop-Verhalten, einschließlich Eingabemethode sowie Ziehen und Ablegen, wird am laufenden Bundle geprüft, nicht allein an den Widget-Tests.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

Der Benchmark öffnet und schließt das echte Fenster mehrere Minuten lang und schaltet den Schnellstart um. Er stellt die Einstellung und die Vorwärm-Unit danach wieder her. Sieh dir #link("/docs/launcher/benchmark")[Benchmark] an, bevor du ihn auf einem Rechner ausführst, den du gerade benutzt.
