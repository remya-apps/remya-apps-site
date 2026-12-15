#import "/components.typ": *

#title[Internals]

= Stack

Flutter 3.50.2, Rust 2024, PipeWire and GStreamer. UI components come from the shared `remya_ui` package.

= Relationship to Core

Settings is a disposable Flutter process. #link("/docs/core")[Remy'a Core] (`remyad`) owns system reconciliation, validation, elevation and persistence, so closing Settings frees its GUI memory without interrupting any background service.

- *Core-driven catalog*: Settings reads `Get("catalog")`, `Get("page:<id>")` and `Search` over the `top.remya.Core1` session D-Bus interface instead of shipping its own static copy of the pages.
- *Conflict handling*: when a managed feature's saved configuration disagrees with live system readback, Settings shows both values. *Adopt system* and *Apply saved* resolve it in either direction.
- *System updates*: the System updates page uses Core's privileged `remya-core-update` helper.

= Remy'a apps directory

The directory lists apps registered as JSON files under:

- `$XDG_DATA_HOME/remya/apps/*.json`
- `<XDG_DATA_DIRS>/remya/apps/*.json` — for example `/usr/share/remya/apps/*.json` for system packages.

Selecting an app calls `OpenApp`, which launches that app's `--settings` window. Bar, Launcher and Screen Capture own their app preferences.

= System integrations

Implemented pages drive these system components:

#table(
  columns: 2,
  table.header([Area], [Backed by]),
  [Night Light], [`hyprsunset`],
  [Idle policy], [`hypridle`],
  [Wallpapers], [`hyprpaper`],
  [Network], [NetworkManager],
  [Camera preview], [PipeWire, GStreamer 1.28+],
  [Volume encryption status], [UDisks2 (read-only)],
  [Printers], [CUPS],
  [Default apps, autostart], [MIME associations, XDG autostart entries],
  [Passkeys], [libfido2 (USB FIDO2). The key needs credential management, a PIN, and desktop access to its hidraw device.],
  [Kiosk preview], [`cage`, in a temporary user session.],
  [File indexing], [LocalSearch (Tracker 3 miner settings).],
  [Shared fonts and formats], [`remya/shared/typography.toml` and `formats.toml`.],
)

= Window

The desktop entry is `top.remya.settings` (`gtk-launch top.remya.settings`). Settings requests a 1280 × 720 logical-pixel window with a 360 × 600 minimum, subject to Hyprland tiling rules.
