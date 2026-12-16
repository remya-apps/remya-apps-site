#import "/components.typ": *

#title[Development]

How the Settings repository is put together and which checks to run. What the window does at runtime is on #link("/docs/settings/internals")[Internals]. Flags are on #link("/docs/settings/cli")[Command line].

= What this process is

Settings is a disposable Flutter client of #link("/docs/core")[Remya Core]. Closing the window ends the process and releases the engine. It does not stop `remyad`. Navigation comes from `Get("catalog")`, page contents from `Get("page:<id>")`, and search from Core's `Search`. Settings does not keep its own copy of the catalog.

The only in-process Rust is the camera preview wrapper under `lib/src/rust/camera_preview/`, connected through `flutter_rust_bridge` 2.13.0. Generated code is in `lib/src/rust/camera_bridge/` and is regenerated, not edited. Everything else, including system writes, stays in Core. A request from Bar or another read-mostly client must not be what causes an authorization prompt. Settings is the client that asks.

Preferences that belong to Bar, Launcher or Screen Capture are not edited here. The Remy'a apps page lists their registrations and opens each app's own settings window.

= Repository

#raw("Cargo.toml                         Rust workspace\nlib/main.dart, lib/app.dart         startup, composition, theme\nlib/features/<feature>/             one feature's UI, state and data\nlib/src/rust/camera_preview/        camera preview wrapper\nlib/src/rust/camera_bridge/         generated Dart bridge\nassets/                             icons and license notices\nlinux/                              GTK runner and packaging templates\ndocs/                               GUI client notes\ntest/                               controllers, widgets, catalog loader\ntool/                               installer and Rust notice generator", block: true)

= Setup

- FVM, with the Flutter SDK pinned in `.fvmrc`.
- Rust from `rustup`, with rustfmt and Clippy from `rust-toolchain.toml`.
- A sibling `../remya-core` checkout at the revision pinned by `.github/workflows/linux.yml`, for `remya_client`, `remya_ui` and the camera crate.
- Linux Flutter build tools: Clang, CMake, Ninja, pkg-config and GTK 3.
- Camera preview links dynamically to PipeWire and GStreamer 1.28 or newer, with the base plugins.
- An installed Core, for D-Bus activation and the system integrations. The GUI does not vendor them.

#raw("fvm install\nfvm flutter pub get\nfvm flutter run -d linux", block: true, lang: "fish")

= Checks

Pick the checks that match the change. Keep a focused test for logic that is not obvious, and exercise the affected page on the desktop. Analysis and a green widget test do not show that an icon glyph rendered. After an icon change, delete the generated `release_bundle_linux-x64_assets.stamp` files under `.dart_tool/flutter_build/` before rebuilding, so the bundled icon font includes the new glyph, then look at the installed window.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\nfvm flutter build linux --debug", block: true, lang: "fish")

Debug and release builds share ephemeral native engine files, so run them one at a time. After a Rust dependency change, refresh the bundled notices:

#raw("python tool/generate_rust_notices.py", block: true, lang: "fish")

A release install writes the bundle, the `remya_settings` command, the desktop entry and the icon. It refuses to replace a running copy.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`python tool/check_source_length.py` warns when a Rust or Dart file passes 800 lines.
