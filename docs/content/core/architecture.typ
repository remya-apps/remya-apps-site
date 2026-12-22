#import "/components.typ": *

#title[Architecture]

Core is the shared backend for every Remy'a app on Hyprland (Rust 2024, D-Bus, Dart CLI). Every app talks directly to the versioned session D-Bus API `top.remya.Core1` at `/top/remya/Core1` rather than depending on another GUI app. This keeps Bar, Screen Capture, Launcher and Settings decoupled.

#warning[
  Core is in Beta. Interfaces and configuration keys can change between releases.
]

= Components

- *`remyad`*: the resident Rust daemon (no Flutter). Started by `top.remya.core.service` under `graphical-session.target`, or on demand through D-Bus activation (`top.remya.Core1.service`).
- *`remya`*: the command-line interface, compiled from Dart, with full operation parity with `top.remya.Core1`. See the #link("/docs/core/cli")[CLI reference].
- *`remya-core-update`*: a dedicated root updater (`upgrade [--include-held]`). It runs a single fixed `pacman -Syu` via `pkexec` and does not expose arbitrary commands or package installation.
- *Client packages*: `packages/remya_client`, a pure Dart D-Bus client; `packages/remya_ui`, the shared Material theme controller, identity assets, account and avatar controls, file and image previews, and the shared settings controls; and `packages/remya_file_icons`, the shared Material file and folder icons.
- *Automatic brightness*: `remyad` can adjust hardware brightness from a light sensor, a daylight estimate, or a camera you select. It starts disabled.

Core also persists the shared Material theme. See #link("/docs/core/settings-model")[Settings model] for how settings are stored and #link("/docs/core/dbus-and-files")[D-Bus & files] for paths.
