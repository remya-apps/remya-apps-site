#import "/components.typ": *

#title[Development]

How to build Core and which checks to run. The pieces of the project are on #link("/docs/core/architecture")[Architecture]. The two measurements are on #link("/docs/core/benchmark")[Benchmark].

= What you are building

Core is a Flutter-free daemon plus a compiled Dart command. `cargo build --release` produces `remyad` and `remya-core-update`. `fvm dart compile exe tool/remya_cli.dart` produces `remya`. The release archive contains those three binaries, the D-Bus activation template, the updater polkit rule, the license and the documentation inputs. It does not contain a GUI.

Applications depend on the Dart packages in `packages/`: `remya_client` (no Flutter), `remya_ui` (theme and settings controls) and `remya_file_icons` (file and folder icons). During development those packages are path dependencies. A published app pins a Core tag.

Do not put one application's preference logic in the daemon. An app adds keys to its own registration under `remya/apps/<id>.json`.

= Setup

- Rust from `rustup`, on the channel in `rust-toolchain.toml`.
- FVM, with the Dart SDK pinned in `.fvmrc`, for `remya` and the packages.
- A normal user session. The daemon is not root. Privileged work goes through the separate updater, and only after Settings has been authorized once.

Debug runs started with `--debug-root <repo>` read `<repo>/config/…`. A normal run uses `$XDG_CONFIG_HOME/remya/`.

= NixOS

The development shell, a private D-Bus smoke test, and running Core next to the apps in a Hyprland virtual machine are described in #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/nixos-debug.md")[NixOS debugging]. Automatic brightness can be checked with `python tests/auto_brightness_smoke.py`, which uses a fake sensor on isolated buses.

= Checks

#raw("(cd packages/remya_client && fvm dart analyze)\n(cd packages/remya_ui && fvm flutter analyze)\n(cd packages/remya_file_icons && fvm flutter analyze && fvm flutter test)\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace", block: true, lang: "fish")

`python tool/check_source_length.py` warns when a Rust or Dart file passes 800 lines. System-write tests use an isolated XDG root and isolated GSettings state. They must not edit the machine's Hyprland configuration.

A source install of the three binaries, the activation file and the user unit is `python tool/install.py` from a release build. The optional Arch updater is a separate, explicit step: `sudo python tool/install_system_updater.py`. Installing or upgrading Core does not install any GUI.
