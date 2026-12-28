#import "/components.typ": *

#title[D-Bus & files]

= D-Bus

- *Interface*: `top.remya.Core1` on the session bus, object path `/top/remya/Core1`.
- *Activation*: `$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` starts `remyad` on demand.
- *systemd*: `$XDG_DATA_HOME/systemd/user/top.remya.core.service` is enabled under `graphical-session.target`.
- *Google APIs*: `GoogleCalendar(request)` and `GoogleTasks(request)` run bounded HTTPS requests for the connected account; OAuth tokens, calendar events, and task payloads are never broadcast on `Changed`.
- *Automatic brightness*: `Get("auto-brightness")` and `Set` on `auto-brightness.enabled`, `.source`, `.interval`, `.output:<output>` and `.reset`. `.interval` is whole minutes from 1 to 120. `Changed("auto-brightness", state)` publishes updates. Hardware brightness observations include `automatic` when the last write was automatic.
- *Interface language*: `Get("interface")` and `Set("interface.language")`. `Changed("interface")` publishes updates. The default is `system`.

= Installed files

- `remyad`, `remya-core-update` and `remya` are installed into `$XDG_DATA_HOME/remya/remya_core/`, with `~/.local/bin/remya` symlinked.
- Configuration lives under `$XDG_CONFIG_HOME/remya/` (see #link("/docs/core/settings-model")[Settings model]); app schemas under `$XDG_DATA_HOME/remya/apps/`.
- Optional Google Desktop OAuth client credentials live at `$XDG_CONFIG_HOME/remya/shared/google-oauth-client.json` (mode `0600`). Refresh tokens and granted metadata are stored in the user's Secret Service keyring (`libsecret`).
- Cache, data, and state live under `$XDG_CACHE_HOME/remya/core/` (including `google-avatar-*.png` and `google-calendar/`), `$XDG_DATA_HOME/remya/core/` (including downloaded code themes in `code-themes/`), and `$XDG_STATE_HOME/remya/core/`.
- Shared interface language is stored at `$XDG_CONFIG_HOME/remya/shared/interface.toml` after the first write.
- Automatic brightness stores `auto-brightness.toml` under `$XDG_CONFIG_HOME/remya/system/`. A camera measurement may briefly write `auto-brightness-camera.json` under `$XDG_STATE_HOME/remya/core/` and removes it after restoring the camera.

= Hyprland files

Core writes only these documented files under `$XDG_CONFIG_HOME/hypr/`, and refuses to modify any that fail strict parsing:

- `remya-settings/*.lua`
- `monitors.lua`
- `hyprsunset.conf`
- `hypridle.conf`
- `hyprpaper.conf`

= Backlight controller opt-in

For built-in panels verified to remain visible at raw brightness `1`, set `REMYA_BACKLIGHT_RAW_ONE` in the `top.remya.core.service` environment to the canonical sysfs controller path (`readlink -f /sys/class/backlight/<controller>`). Other controllers use a conservative 1% raw floor.

= System updater

- *Packaged installs*: `/usr/lib/remya-core/remya-core-update`.
- *Source installs* (`sudo python tool/install_system_updater.py`): `/usr/local/libexec/remya-core-update`, with a per-user polkit rule.

#note[
  Core performs no automatic migration from the pre-split all-in-one Settings package. See #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration] for the exact file paths.
]
