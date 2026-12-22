#import "/components.typ": *

#title[Configuration & internals]

= Tech stack

Bar is built with Flutter (3.47.9) and Material Design 3 Expressive, with Rust (2024 edition) and `gtk-layer-shell`. A single Flutter engine drives the per-monitor bars, floating hover/click cards (`BarPopup`), tooltips and the standalone settings window.

Each bar reserves a 40-logical-pixel exclusive layer on its GDK monitor, at the `top` or `bottom` edge.

= Files and services

Installing:

- places the bundle under `$XDG_DATA_HOME/remya/remya_bar/`;
- adds `remya_bar` to `~/.local/bin`;
- registers Bar's preference schema with Core at `$XDG_DATA_HOME/remya/apps/remya-bar.json` (preferences are read through Core as `AppPreferences('remya-bar')`);
- enables the user unit `top.remya.bar.service` under `graphical-session.target`.

Notification history is stored in SQLite. Shelf state is `$XDG_STATE_HOME/remya/bar/shelf.json`. Pasted images live in `shelf-images/` beside it and are removed after they leave the shelf and undo can no longer restore them.

= Dependencies

- *Required*: `gtk-layer-shell` (dynamically linked, LGPL), `wayland`, `libxkbcommon`, `sqlite`, `inter-font`, `noto-fonts-cjk`, `networkmanager`, `bluez`, and Remy'a Core.
- *Optional*: `nvidia-utils` (`libnvidia-ml.so.1`, used through NVML for NVIDIA GPU metrics) and `codexbar-cli` (the `codexbar` binary, for AI quota rings).

Other integrations: media uses MPRIS; the tray is a native StatusNotifierItem (SNI) host and DBusMenu client; software dimming uses `hyprsunset`; Google Calendar, Google Tasks and Google profile picture sync use Core's Google OAuth integration; Quick Settings can toggle Core automatic brightness from the brightness slider.

= Layer namespaces & CLI

The notification panel and sidebar use the layer namespaces `top.remya.bar/notifications-panel` and `top.remya.bar/sidebar`; disable Hyprland's `layersIn` animation on them (see #link("/docs/bar/install")[Install & update]).

For command-line flags, settings page IDs, and D-Bus shortcut signals, see #link("/docs/bar/cli")[Command line]. Building from source is on #link("/docs/bar/development")[Development].
