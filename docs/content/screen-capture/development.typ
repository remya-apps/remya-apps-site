#import "/components.typ": *

#title[Development]

How the Screen Capture repository is put together, what you need to build it, and which checks to run. Preferences and the capture pipeline are on #link("/docs/screen-capture/internals")[Configuration & internals]. Subcommands are on #link("/docs/screen-capture/cli")[Command line]. The release measurement is the #link("/docs/screen-capture/benchmark")[benchmark].

= Stack

- *Flutter* is pinned to 3.50.2 with FVM, and the UI is Material Design 3 Expressive (`material_ui`).
- *Rust* is the 2024 edition, in a Cargo workspace at the repository root, on the channel in `rust-toolchain.toml`.
- *`flutter_rust_bridge` 2.13.0* exposes the `capture` and `ocr` crates. `capture` does Wayland frame capture, PNG encoding, QR decoding and scrolling stitches. `ocr` runs offline PP-OCRv6. Generated bridge code is not edited by hand.
- *GTK and `gtk-layer-shell`* own the per-monitor overlays, floating toolbars, and the undecorated editor and settings windows.
- Recording uses GPU Screen Recorder. The video editor uses `libmpv` through `media_kit` for preview and FFmpeg for thumbnails and export.
- *Remya Core* is reached as `top.remya.Core1` through `remya_client` and `remya_ui`, for the shared theme, fonts, interface language and Screen Capture's preferences.

#raw("Flutter UI (overlays, editors, ruler, settings)\n        │  flutter_rust_bridge 2.13.0\nRust workspace\n  capture    Wayland frames, PNG, QR, scrolling stitches\n  ocr        offline PP-OCRv6\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, language, preferences", block: true)

= Repository

- `lib/main.dart` and `lib/app.dart` dispatch subcommands, start the resident process, and apply the theme.
- `lib/features/` holds `screenshot`, `image_editor`, `text_recognition`, `recording`, `video_editor`, `color_picker`, `ruler`, `settings` and `capture_controls`.
- `lib/src/rust/` holds `capture`, `ocr` and `core`. `lib/src/rust_bridge/` is the generated Dart side.
- `linux/` is the native runner and the desktop packaging, including `remya-screen-capture.json`.
- `showcase/` renders the README figures. See `showcase/README.md`.
- `benchmark/run.py` is the release benchmark. `tool/install.py` installs the bundle.

= Setup

- FVM, with the Flutter SDK pinned in `.fvmrc`.
- Rust from `rustup`.
- A sibling `../remya-core` checkout at Core `v0.7.0` while developing, for `remya_client` and `remya_ui`. A release bundle does not need it.
- Remya Core installed and running for a real session.

#table(
  columns: 2,
  table.header([Packages], [Used for]),
  [`grim`, `wl-clipboard`], [A Wayland capture fallback, and the clipboard.],
  [`gtk-layer-shell`, `wayland`, `wayland-protocols`], [Overlays and the native runner.],
  [`fontconfig`], [The editor's font list.],
  [`gpu-screen-recorder`], [Hardware screen recording.],
  [`ffmpeg`, `mpv`, `libepoxy`], [Preview, timeline thumbnails and export.],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

After a bridge API change, regenerate with codegen 2.13.0, then format both sides:

#raw("flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\ncargo fmt --all\nfvm dart format lib/src/rust_bridge", block: true, lang: "fish")

= Checks

Debug and release Flutter builds share ephemeral native engine files, so run them one at a time.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` warns when a Rust or Dart file passes 800 lines. A passing test suite does not show that an overlay landed on the right monitor. Check the shortcut you changed on a live Hyprland session.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

The benchmark opens the region overlay on every display, repeatedly, and toggles fast startup. It restores the preference and the prewarm unit afterwards. See #link("/docs/screen-capture/benchmark")[Benchmark] before you run it on a machine you are using.
