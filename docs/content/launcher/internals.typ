#import "/components.typ": *

#title[Configuration & internals]

= Settings pages

Pages registered for `remya_launcher --settings <page>` (also shown under *Settings → Remy'a apps*):

#table(
  columns: 2,
  table.header([Page ID], [Options]),
  [`startup`], [Startup mode: *On demand* (exit on close) or *Fast startup* (resident background window).],
  [`shortcuts`], [Desktop shortcuts for toggle, clipboard and characters, plus in-app shortcut overrides.],
  [`language`], [Shared interface language. The same choice applies to every Remy'a app.],
  [`clipboard`], [Enable history, max unpinned items (1–5000), retention days (1–365).],
  [`emoji`], [`Ctrl+Enter` paste into the previous Hyprland window; recent emoji list.],
  [`files-search`], [Search roots and exclusions.],
  [`files-history`], [History on/off (default on), local recording, system XBEL, external providers (files: `memy`, folders: `zoxide`; read-only by default), retention.],
  [`files-preview`], [Preview byte limits.],
  [`files-actions`], [Custom editor, terminal and file-manager commands.],
  [`web`], [Enabled browser profiles and default search engine.],
  [`apps`, `hidden-apps`], [App list and hidden apps.],
  [`material-theme`], [Shared Material theme synced via Core.],
)

= systemd user services

#table(
  columns: 2,
  table.header([Unit], [Role]),
  [`top.remya.launcher.apps.service`], [Background installed-apps index.],
  [`top.remya.launcher.clipboard.service`], [Wayland clipboard watcher (`remya-launcher-clipboard`).],
  [`top.remya.launcher.gui.service`], [Prewarmed resident GUI (`--background`) for instant toggle, controlled by the `resident-startup` preference.],
)

= Clipboard daemon

- *Storage*: SQLite at `$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3`.
- *Limits*: 500 unpinned items, 30 days by default (pinned exempt); selections up to 64 MiB; decoded images up to 24 MP (PNG, JPEG, WebP, GIF, BMP); images over 20 MB keep a thumbnail.
- *Sensitive entries*: masked in memory for up to 45 seconds and never written to disk.
- *Policy sync*: reads settings from Core over D-Bus (`top.remya.Core1`); capture and pruning pause if Core is unavailable or returns invalid settings.
- *Known limitation*: `wlr-data-control` does not report the source application, so per-app labels and exclusion lists cannot be implemented reliably.

= Search backends

- *Files*: content search uses `ripgrep`; the *Copy file* action uses `wl-copy` from `wl-clipboard`.
- *Web*: local index of Firefox and Chromium history and bookmarks (with persistent favicons), built only for opted-in profiles.
- *Calculator*: `fend-core` with chemistry molar mass and concentration conversions, grouped and natural-language dates, and ECB rates that refresh once per session when missing or stale. A pinned calculation type and pinned history entries are stored with the history.
- *Characters*: offline Emoji 18.0 data in 7 languages. The symbols catalog is generated in the same schema and uses the same search. Symbols also index Unicode NamesList aliases, Typst and Julia/LaTeX names, and curated everyday synonyms. An exact symbol keyword ranks above partial emoji matches.

= Search ranking

Apps, Files and Web run as separate processes but share one scoring function (the `remya_launcher_core` crate), so their scores are directly comparable and the GUI only merges and sorts. For background and user-facing behavior, see #link("/docs/launcher/search#how-results-are-ranked")[How results are ranked].

#raw("score = prior × quality × (1 + 0.6 × habit + 1.5 × affinity)", block: true)

#table(
  columns: 2,
  table.header([Signal], [Definition]),
  [`prior`], [App 1.0, page 0.9, file 0.9. A file with neither habit nor affinity is multiplied by a further 0.8.],
  [`quality`], [Text match from 0 to 1. Zero means no match, whatever the history.],
  [`habit`], [`F / (F + k)`, where `F` sums uses with a 14-day half-life and `k` is 5 for apps, 8 for pages and files. Pinned items get at least 0.5.],
  [`affinity`], [`n² / (n² + 4)`, where `n` sums past choices with a 30-day half-life: weight 1 for the same query, or the length ratio when the stored query starts with the current one. The square keeps a single choice weak (0.2) while four choices reach 0.8.],
)

== Match quality

#table(
  columns: 2,
  table.header([Match], [Quality]),
  [Exact], [1.00],
  [Prefix], [0.90 + 0.05 × query length ÷ field length],
  [Start of a later word], [0.82],
  [Initials, prefix (2+ characters)], [0.80],
  [Initials, contained (2+ characters)], [0.55],
  [Substring (2+ characters)], [0.50],
  [Compact subsequence (3+ characters, span at most twice the query)], [0.30],
)

The best weighted field wins. Queries with several words use the better of the whole phrase and 0.95 × the mean over words, where every word must match.

== Per source

- *Apps*: name 1.0, English name 0.98, full pinyin 0.88, command and desktop ID 0.75 (literal matches only), pinyin initials 0.70, generic name 0.65, keywords 0.60, comment 0.40. Uses count within the configured frequent-apps window.
- *Files*: candidates are a parallel walk of the search roots plus history, pinned items and places, deduplicated by canonical path. History items may lie outside the roots but must pass the exclusions. A query word that matches only a parent folder has quality 0.25. Up to four levels below a used folder, items inherit 0.4 × its habit. A walk stops after 1,000,000 entries or 3 seconds (0.6 seconds in All); history candidates are returned first. External scores require `zoxide` 0.9+ or `memy` 1.0+.
- *Web*: host first label 0.97, last path segment 0.90, title 0.88, other path segments 0.82, bookmark folder 0.60, query string and fragment 0.20; matching both title and address adds 0.04, and search result pages are multiplied by 0.5. `F` is up to 50 visits decayed from the last visit, plus 3 per decayed open from Launcher, plus 2 if bookmarked. The index holds the last 90 days of history (up to 30,000 URLs per profile). It is checked every 60 seconds while the Web service runs; unchanged sources are skipped and only changed rows are written. When Chromium holds its history database locked, Launcher reads a temporary snapshot (databases up to 256 MiB).

== Merging in All

The GUI publishes once all sources have answered, or after 200 ms without Files and Web if Apps is ready. It waits at most 1 second for Apps. Slower results are added without displacing the first row. File and page scores below 0.25 are dropped and 12 results are kept.

== Stored choices

Each source keeps its own choices under the same user: Apps and Files up to 365 days, Web up to 90 days, at most 2,048 each. Files records choices only while *Files history* and *Record local launches* are on. Choices made in private windows are not stored.

= Dependencies

- *Required*: Remy'a Core `v0.7.0`, `gtk3`, `gtk-layer-shell`, `fontconfig`, `wayland`, `libxkbcommon`, `xdg-utils`, `ripgrep`, `wl-clipboard`.
- *Optional*: `inter-font`.

= Tech stack

Flutter 3.50.2 · Rust 2024 · SQLite · gtk-layer-shell. Licensed under PolyForm Noncommercial 1.0.0.

Building from source is on #link("/docs/launcher/development")[Development].

Source: #link("https://github.com/remya-apps/remya-launcher")[remya-apps/remya-launcher].
