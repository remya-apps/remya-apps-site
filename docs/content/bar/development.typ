#import "/components.typ": *

#title[Development]

How the Bar repository is put together, what you need to build it, and which checks to run. Runtime files and the command line are on #link("/docs/bar/internals")[Configuration & internals] and #link("/docs/bar/cli")[Command line]. The release measurement is the #link("/docs/bar/benchmark")[benchmark].

= Stack

- *Flutter* is pinned to 3.47.9 with FVM, and the UI is Material Design 3 Expressive (`material_ui`). Flutter 3.50.2 can crash while presenting a Wayland frame with Mesa EGL. Do not bump the pin until #link("https://github.com/remya-apps/remya-bar/blob/v0.7.0/test/bar_window_smoke.py")[`test/bar_window_smoke.py`] has been run on a live Hyprland session.
- *Rust* is the 2024 edition, in a Cargo workspace at the repository root, on the channel in `rust-toolchain.toml`.
- *`flutter_rust_bridge` 2.13.0* connects two handwritten crates to Flutter: `remya_bar_hyprland` (Hyprland IPC) and `remya_bar_system` (cached `/proc`, sysfs, GPU and MPRIS). Generated bridge code is not edited by hand.
- *GTK and `gtk-layer-shell`* own the per-monitor bar windows, the floating `BarPopup` hosts, and the standalone `--settings` window. The layer-shell library is LGPL and stays dynamically linked.
- *Remya Core* is reached over the session bus as `top.remya.Core1`, through `remya_client` and `remya_ui`. Core stores the shared theme and Bar's preferences. One Flutter engine draws every monitor, the popups and the settings window.

#raw("Flutter UI (bars, popups, settings)\n        │  flutter_rust_bridge\nRust workspace\n  hyprland   Hyprland socket IPC and events\n  system     /proc, sysfs, GPU, MPRIS, tray\n        │  D-Bus top.remya.Core1\nremyad     theme, preferences, Google account", block: true)

= Repository

- `lib/main.dart` and `lib/app.dart` start the process and compose the root widget.
- `lib/features/<feature>/` keeps each feature's UI, state and data access together. Features include workspaces, shelf, weather, time, notifications, tray, resources and the sidebar.
- `lib/src/rust/` holds the crates: `hyprland`, `system`, an empty `core` crate, and the generated bridge crates.
- `linux/` is the native GTK runner, layer-shell setup and packaging.
- `linux/packaging/remya-bar.json` is the preference schema Core installs.
- `showcase/` renders the README figures from real widgets. See `showcase/README.md`.
- `benchmark/run.py` is the release benchmark. `tool/install.py` installs the bundle and the systemd user unit.
- `assets/icons/` holds the app icon and feature icons.

= Setup

- FVM, with the Flutter SDK pinned in `.fvmrc`.
- Rust from `rustup`, so the workspace toolchain file applies.
- A sibling `../remya-core` checkout while developing. It supplies `packages/remya_client`, `packages/remya_ui` and `packages/remya_file_icons`. A compiled release bundle does not need that checkout.
- Remya Core installed and running for a real session (`top.remya.Core1` activation and `top.remya.core.service`).

Arch packages used to build and run:

#table(
  columns: 2,
  table.header([Packages], [Used for]),
  [`gtk-layer-shell`, `wayland`, `libxkbcommon`, `wayland-protocols`], [Layer-shell surfaces, input, and `wayland-scanner`.],
  [`sqlite`], [Notification history.],
  [`wl-clipboard`], [Optional. Copy and paste on the shelf, including clipboard images.],
  [`inter-font`, `noto-fonts-cjk`], [UI type and CJK fallback. CJK is optional at build time.],
  [`networkmanager`, `bluez`], [Quick Settings network and Bluetooth toggles.],
  [`nvidia-utils`], [Optional. `libnvidia-ml.so.1` for NVIDIA GPU metrics.],
  [`codexbar-cli`], [Optional. The `codexbar` binary for AI quota.],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

After a bridge API change, regenerate both bridges with `flutter_rust_bridge_codegen` 2.13.0 and `cargo-expand` on `PATH`. Use the FVM Flutter SDK:

#raw("PATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\nPATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.system.yaml\nfvm dart format lib/src/rust/hyprland_bridge lib/src/rust/system_bridge\ncargo fmt --all", block: true, lang: "fish")

= Checks

Run the checks that match the change. Debug and release Flutter builds share ephemeral native engine files, so do not run them at the same time.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug\ncmake --build build/linux/x64/debug --target bar_lifecycle_test\nbuild/linux/x64/debug/bundle/bar_lifecycle_test\npython test/bar_window_smoke.py", block: true, lang: "fish")

`bar_lifecycle_test` covers native window lifetime. `bar_window_smoke.py` needs a running Hyprland session and checks the layer surface. `python tool/check_source_length.py` warns when a Rust or Dart file passes 800 lines.

A release install is:

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`tool/install.py` installs under your XDG data home, enables `top.remya.bar.service` for the graphical session, and restarts it. On a machine where that unit is your daily bar, stop only the extra development processes you started.
