#import "/components.typ": *

#title[Development]

How the Launcher repository is put together, what you need to build it, and which checks to run. Services and ranking are on #link("/docs/launcher/internals")[Configuration & internals]. Flags are on #link("/docs/launcher/cli")[Command line]. The release measurement is the #link("/docs/launcher/benchmark")[benchmark].

= Stack

- *Flutter* is pinned to 3.50.2 with FVM. The UI is Material Design 3 Expressive (`material_ui`). Shared controls come from `remya_ui`, and file and folder icons from `remya_file_icons`.
- *Rust* is the 2024 edition, in a Cargo workspace at the repository root, on the channel in `rust-toolchain.toml`.
- The `core` crate is the shared search-ranking model. It does no I/O and has no dependencies, so app, file and web scores can be compared directly.
- Resident helpers and on-demand sidecars talk to Flutter over local Unix sockets and structured stdio. `remya-launcher-clipboard` and `remya-launcher-apps` are systemd user services. Calculator, files and web start when a search needs them.
- *GTK and `gtk-layer-shell`* own the overlay, input method handling, and the undecorated `--settings` window. The layer-shell library stays dynamically linked.
- *Remya Core* is reached as `top.remya.Core1` through `remya_client` and `remya_ui`, for the shared theme, fonts and Launcher's preferences.

#raw("Flutter UI (overlay, previews, settings)\n        │  Unix sockets and stdio\nRust workspace\n  core         ranking model, no I/O\n  apps         resident application index\n  clipboard    resident Wayland clipboard watcher\n  files, web, calculator    on-demand sidecars\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, preferences", block: true)

= Repository

- `lib/main.dart` and `lib/app.dart` parse flags and compose the root widget.
- `lib/features/` holds `launcher`, `apps`, `windows`, `files`, `web`, `clipboard`, `calculator`, `emoji` and `preview`.
- `lib/src/rust/` holds `core`, `apps`, `clipboard`, `calculator`, `files` and `web`.
- `linux/` is the GTK runner and desktop metadata.
- `packaging/aur/` holds the Arch recipes.
- `showcase/` renders the README figures. See `showcase/README.md`.
- `benchmark/run.py` is the release benchmark. `tool/install.py` installs the bundle and the user services.

= Setup

- FVM, with the Flutter SDK pinned in `.fvmrc`.
- Rust from `rustup`.
- A sibling `../remya-core` checkout while developing, for `remya_client`, `remya_ui` and `remya_file_icons`. A release bundle does not need it.
- Remya Core installed and running for a real session.

#table(
  columns: 2,
  table.header([Packages], [Used for]),
  [`gtk3`, `gtk-layer-shell`, `wayland`, `libxkbcommon`, `fontconfig`], [The overlay, the GTK runner, input and fonts.],
  [`ripgrep`], [Searching inside file contents.],
  [`wl-clipboard`], [Copying a file or text out of a result.],
  [`clang`, `cmake`, `ninja`, `python`], [The native runner and `tool/install.py`.],
  [`inter-font`, `ttf-jetbrains-mono`, `noto-fonts-emoji`, `noto-fonts-cjk`], [Optional defaults for display, monospace, emoji and CJK.],
)

#raw("fvm install\nfvm flutter pub get --enforce-lockfile", block: true, lang: "fish")

= Checks

Debug and release Flutter builds share ephemeral native engine files, so run them one at a time.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\npython -m unittest tool.test_install\n\ncargo fmt --all -- --check\ncargo clippy --locked --workspace --all-targets -- -D warnings\ncargo test --locked --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` warns when a Rust or Dart file passes 800 lines. Installed desktop behavior, including input method and drag and drop, is checked against the running bundle rather than the widget tests alone.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

The benchmark opens and closes the real window for several minutes and toggles fast startup. It restores the preference and the prewarm unit afterwards. See #link("/docs/launcher/benchmark")[Benchmark] before you run it on a machine you are using.
