#import "/components.typ": *

#title[Settings model]

= Tiers

Core splits configuration into three tiers so installing one app never silently changes unrelated desktop settings:

#table(
  columns: 3,
  table.header([Tier], [Owner], [Persistence path]),
  [System], [Feature crates (`display`, `input`, `network`, `power`, `sound`, ...)], [`$XDG_CONFIG_HOME/remya/system/`],
  [Shared], [Material theme (`theme.toml`), time and date formats (`formats.toml`), interface language (`interface.toml`), font lists (`typography.toml`), code themes (`code-theme.toml`), wallpaper accent (`accent.toml`), AI endpoints (`ai.toml`), optional Google OAuth client (`google-oauth-client.json`)], [`$XDG_CONFIG_HOME/remya/shared/`],
  [App], [Individual app registrations in `remya/apps/<id>.json`], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

= Managed on demand

A system feature becomes *managed* only when its saved snapshot file exists: after `remya manage <feature>`, after opening its page in Settings, or after a successful `set` or `resolve`. Until then, `remyad` only observes live state and never writes Hyprland or system files on startup.

When a managed preference changes outside Remy'a and Core can verify the new value, it updates the saved snapshot on refresh. That update does not write back to the system. Pending confirmations and failed writes stay as they are. If the saved value and the live desktop still disagree, Core reports a conflict and waits for an explicit decision: `resolve <feature> system` (adopt the live system value) or `resolve <feature> settings` (apply the saved value).

Values that change naturally always follow live state: volume, mute, default audio devices, Wi-Fi radio, VPN/hotspot state, CUPS queues and autostart entries.

= Automatic brightness

Automatic brightness is a system setting, but it does not use Manage and Resolve. It starts off and writes nothing until the first successful Set, which creates `auto-brightness.toml`. Learned curves live in that file. Opening Display in Settings does not turn it on.

= App-owned preferences

Apps register strict Draft 2020-12 JSON Schemas in `$XDG_DATA_HOME/remya/apps/<id>.json`. A changed registration is read on the next request, so an upgrade does not need a Core restart. Core:

- validates writes atomically and rejects JSON `null` values;
- computes a SHA-256 revision for each value;
- supports `Replace(id, json, revision)`, so concurrent editors detect conflicts instead of silently overwriting another window.
