#import "/components.typ": *

#title[Data locations]

Remy'a follows the XDG base directory layout. Only absolute XDG variables are honored; a relative value falls back to the default under `$HOME`.

#table(
  columns: 2,
  table.header([Purpose], [Default location]),
  [System settings], [`~/.config/remya/system/` (includes `auto-brightness.toml` after automatic brightness is first saved)],
  [Shared theme, time and date formats, fonts, accent, Google account and AI config], [`~/.config/remya/shared/`],
  [App preferences (managed by Core)], [`~/.config/remya/<app>/settings.toml`],
  [App preference registrations], [`~/.local/share/remya/apps/<id>.json`],
  [Daemon state and SQLite databases], [`~/.local/state/remya/` (Core may briefly keep `auto-brightness-camera.json` while a camera measurement restores the camera)],
  [Cache (avatars, previews, Calendar)], [`~/.cache/remya/`],
)

= Resident services

These run under the `systemd` user session, bound to `graphical-session.target`:

- `top.remya.core.service` — the Core daemon, which also provides the `top.remya.Core1` session D-Bus service.
- `top.remya.bar.service` — Remy'a Bar.
- `top.remya.launcher.apps.service`, `top.remya.launcher.clipboard.service`, and `top.remya.launcher.gui.service` — Launcher's app index, Wayland clipboard history, and optional resident GUI service.

Install or upgrade Core before any app so shared schemas and the `top.remya.Core1` interface stay compatible. See #link("/docs/core")[Core] for the full settings model and API.
