#import "/components.typ": *

#title[CLI reference]

Every D-Bus method on `top.remya.Core1` has a matching `remya` subcommand. Output is UTF-8 JSON.

#table(
  columns: 2,
  table.header([Command], [Purpose]),
  [`remya get <key>`], [Read `theme`, `catalog`, `page:<id>`, `system`, `display`, `display-brightness`, `auto-brightness`, `display-gamma`, `night-light`, `hostname`, `date-time`, `network`, `proxy`, `airplane`, `bluetooth`, `sound`, `power`, `battery-saver`, `battery-history:<json>`, `cameras`, `account-information`, `google-account`, `passkeys`, `kiosk`, `formats`, `interface`, `typography`, `code-theme`, `search-index`, `storage`, `printers`, `cleanup`, `startup`, `background`, `accent`, `fonts`, `system-information`, `updates`, `about`, or `<app-id>.<key>`.],
  [`remya get auto-brightness`], [Read automatic brightness settings, the active light source, the latest reading and each display.],
  [`remya set auto-brightness.enabled <true|false>`], [Turn automatic brightness on or off. It starts off.],
  [`remya set auto-brightness.source <sensor|daylight|camera>`], [Choose the light source. A camera is used only when selected.],
  [`remya set auto-brightness.interval <1-120>`], [Minutes between camera readings. Default 5.],
  [`remya set auto-brightness.output:<output> <true|false>`], [Include or skip one display.],
  [`remya set auto-brightness.reset reset`], [Forget learned brightness and start again from the current level.],
  [`remya get interface`], [Read the shared interface language. Default `system`.],
  [`remya set interface.language <language>`], [Set the language of Remy'a apps: `system`, or `en`, `zh-Hans`, `zh-Hant`, `ja`, `ko`, `de`, `fr`, `es`, `pt-BR`, `ru`, `it`, `pl`, `nl`, `tr`, `uk`, `cs`, `sv`, `id`, `vi` or `th`. Does not change the system locale. Missing translations stay English.],
  [`remya highlight`], [Highlight text from standard input with the shared code theme. `--path`, `--language`, `--dark` and `--ansi` choose the file hint, syntax, dark slot and terminal colors.],
  [`remya set <id> <value|->`], [Validate, atomically persist, and apply a system, shared, or app setting (`-` reads the value from stdin). Includes `google-account.connect`, `google-account.avatar-sync`, `google-account.disconnect`, and `google-account.cancel`.],
  [`remya google-calendar <json|->`], [Read Google calendars and expanded recurring events for the connected account (`-` reads JSON from stdin).],
  [`remya google-tasks <json|->`], [Run an account-bound Google Tasks operation (`-` reads JSON from stdin).],
  [`remya passkey-list <device-id>` / `remya passkey-delete <device-id> <id>`], [List or delete discoverable passkeys on one USB security key. The PIN is prompted and is not stored.],
  [`remya get backup.configuration-export` / `remya theme-backup-preview <json|->` / `remya set backup.configuration-restore <json|->`], [Export, review and restore the shared Material theme.],
  [`remya replace <app>.<key> <json|-> <rev>`], [Revision-checked write for an app preference (`-` reads JSON from stdin).],
  [`remya manage <feature>`], [Capture the current live snapshot of a system feature and start managing it.],
  [`remya resolve <feature> <source>`], [Resolve a conflict with `system` or `settings` (or `keep` / `revert` for pending `display` mode changes).],
  [`remya install-appimage <path>`], [Install an AppImage and show its progress in Settings.],
  [`remya list` / `remya search <query>`], [List catalog controls, or search them. Every word must match. Exact names and IDs rank first, then prefixes, then broader matches.],
  [`remya open [page]` / `remya open-app <id> [page]`], [Open Settings, or launch an app's `[Desktop Action settings]` with `--settings [page]`.],
  [`remya watch [theme|all]`], [Stream `Changed` signals as JSON lines.],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [Refresh live observations, restart the system, close the Settings GUI, or shut down `remyad`.],
)

See #link("/docs/core/settings-model")[Settings model] for what `manage` and `resolve` mean.
