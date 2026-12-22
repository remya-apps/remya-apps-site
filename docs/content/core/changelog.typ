#import "/components.typ": *

#title[Changelog]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- Automatic brightness can follow the light on each supported display. It is off until you turn it on. Core uses an ambient light sensor or a daylight estimate, and uses a camera only if you select one.
- A manual brightness change stays until the light changes. You can reset learned brightness, and you can leave a display out.
- Changing the shared theme or appearance is less likely to stay blocked after another update.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[Release notes]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- When a managed system preference changes outside Remy'a, Core updates its saved snapshot on refresh if it can verify the new value. That update does not write back to the desktop. Pending confirmations and failed writes are left as they are.
- Shared code themes for syntax highlighting, shared Material file icons, and image previews that include SVG and more raster formats.
- A changed app registration is picked up on the next request. Core does not need a restart.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[Release notes]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Shared time and date formats and font lists for Remy'a apps: 12-hour or 24-hour time, short date, first day of the week, and display, monospace and emoji fonts.
- Settings search ranks exact names and IDs first, then prefixes, then broader matches.
- Keyboard repeat, Num Lock, layout-aware shortcuts, and sound device profiles and ports.
- USB security keys: list and delete discoverable passkeys. Single-application kiosk sessions, with a nested preview and an optional sign-in session.
- Export and restore of the shared Material theme, and shared file and text previews for Remy'a apps.
- The background service uses less memory after a reload.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[Release notes]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Shared Google account service: PKCE S256 + OpenID Connect desktop OAuth flow with tokens stored in the Secret Service keyring (`libsecret`), optional profile picture sync, read-only Google Calendar snapshots, and Google Tasks read/write.
- Per-output display dimming isolation via `hyprsunset`, and an opt-in `REMYA_BACKLIGHT_RAW_ONE` environment variable for panels verified at raw backlight `1`.
- Unified MD3E choice controls (`SettingsSegmentedButton` and `SettingChoice`) in `remya_ui`.
- NixOS development shells (`shell.nix`, `nix/flutter-shell.nix`) and debugging guide.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[Release notes]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Shared Material theme and profile picture, editable from any Remy'a app.
- Choose which display a touchscreen belongs to.
- Shows whether each disk volume is encrypted (read-only).
- More reliable: time limits on waiting for credentials, and apps reconnect automatically to live updates.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[Release notes]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- First standalone beta, split out of Settings: the background service, the `remya` command-line tool, storage for app preferences, careful handling of system settings, and the optional system updater.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[Release notes]
