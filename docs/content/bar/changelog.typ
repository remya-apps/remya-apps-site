#import "/components.typ": *

#title[Changelog]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- *Edit mode*: hold any pill for 250 ms, or press *Edit tiles* in Quick Settings. Drag pills between groups, drag a whole group, choose which group stays centered, or hide a pill. The Quick Settings pill cannot be hidden. In the same mode, resize, rearrange, add or remove Quick Settings tiles. #kbd("Ctrl") + #kbd("Z") undoes and #kbd("Ctrl") + #kbd("Y") redoes while Quick Settings has focus. Tile edits stay a draft until *Done* or #kbd("Escape"). Closing the sidebar drops unsaved tile edits.
- *Language*: the interface follows Core's shared language (20 languages). *Settings → Language* (`remya_bar --settings language`) applies to every Remy'a app.
- *Tasks*: *Working on*, *Today*, *Upcoming* and *Later*. Tasks due after the upcoming range (3, 7 or 14 days) appear under *Later*.
- *Battery*: power modes show icons. The performance label is *Perf*. Color follows charge, power saver, or low battery, using the same color roles as the weather card.
- *Tray*: menus stay compact and scroll when long.
- *AI quota*: `codexbar` is found outside the session PATH, including Homebrew and `~/.local/bin`.
- Requires Core `v0.7.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[Release notes]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- *Shelf*: paste a clipboard image with #kbd("Ctrl") + #kbd("V"). Edit staged text in the preview, and open a file's location. Row buttons no longer wait for a double click.
- *Quick Settings*: the brightness slider icon turns automatic brightness on or off. Automatic changes do not show the brightness pop-up.
- *Weather*: weather-matched colors follow the condition glyphs. Cloudy and fog keep the app theme.
- Requires Core `v0.6.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[Release notes]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *Workspaces*: point at a workspace to preview its windows, and drag a window onto another workspace.
- *Shelf*: an empty shelf stays compact. With items in it, a preview sits beside the list, including highlighted code and images.
- *Weather*: the hourly chart draws precipitation behind the temperature line.
- *Quick Settings*: a Screen ruler tile opens the ruler in #link("/docs/screen-capture")[Screen Capture] 0.6.0 or newer.
- *Upgrade*: if Bar settings already contain an `[actions]` table, add `ruler = ""` so the Screen ruler tile keeps its default command.
- Requires Core `v0.5.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[Release notes]

= v0.4.1 #release-date("2026-12-05") #badge("beta", "Beta")

- Fixed the Quick Settings Screen record and Color picker tiles with Screen Capture v0.5.0.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[Release notes]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- *Timers*: countdowns, alarms and a stopwatch, with a Time pill and panel and a timer that can be pinned to the desktop.
- *Shelf*: files, text and new downloads. Drag items to the bar, paste in the panel, or use `remya_bar shelf`.
- *Commands*: `remya_bar timer`, `stopwatch` and `shelf` talk to the bar that is already running. They do not start it.
- *Time and date*: the clock uses the shared Remy'a time and date formats.
- *AI quota*: there is no longer a three-provider pin limit. With none pinned, the bar shows every tracked provider. The compact pill shows the tightest window's reset time when quota is low.
- *Resources*: GPU utilization history stays filled in while the Resources card is closed. Visible widgets update on their own, and system metrics are sampled only when something on screen needs them.
- Requires Core `v0.4.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[Release notes]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- *Weather*: added a weather bar item and forecast panel with hourly and 7-day forecasts, saved locations, unit settings and weather-matched colors.
- *Calendar & Tasks in the clock card*: added read-only Google Calendar integration (month, week and agenda views with meeting links) and Google Tasks integration (*Working on*, *Today* and *Upcoming* views with task completion and undo; full editing opens Google Tasks in the browser).
- *Google account*: added optional Google account sign-in and profile picture sync in *Settings → Account*.
- *Layout settings*: redesigned Layout settings with row-by-row pill arrangement, live pill previews, per-card hover or click triggers, and configurable System card refresh rate and graph history range.
- *Notifications*: redesigned grouped notification history and desktop alerts, added left or right popup placement, and added an option to clear critical notifications with Clear All.
- *OSD & dimming*: added mouse dragging for volume and brightness pop-up sliders, and scoped software dimming to the selected output.
- *Quick Settings & keyboard*: added dark mode, airplane mode, power saver, mic mute and #link("/docs/launcher")[Launcher] clipboard tools to Quick Settings, and added Launcher *Characters* and *Clipboard* buttons to the on-screen keyboard.
- *Breaking change*: replaced the `remya-bar.tasks` preference with `remya-bar.tasks-clock` as Tasks moved into the clock card.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[Release notes]

= v0.2.1 #release-date("2026-11-18") #badge("beta", "Beta")

- Volume, mute and brightness pop-ups now show while an app is fullscreen.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[Release notes]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Choose whether the bar sits at the top or bottom (*Settings → Layout*). Panels, menus, tooltips and pop-ups flip to match, and layout changes animate.
- Shared Material theme and profile picture, applied before the settings window opens.
- Bars, panels and settings now run together as one app, and system-stat graphs keep their history when the bar is rebuilt.
- Better recovery when a display reconnects.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[Release notes]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- First beta, now built on Remy'a Core `v0.1.0`, with a standalone settings window and pop-ups that also react to system events.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[Release notes]

= Development previews

- *`v0.1.0-dev.20261111.0` (2026-11-11)*: notification history kept across restarts, AI usage item and panel, and recovery after a display disconnects or the computer sleeps. (#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[Release notes])
- *`v0.1.0-dev.20261109.0` (2026-11-09)*: first preview with a bar on each monitor, workspaces, media, tray, clock, system stats, battery, NVIDIA GPU stats and Quick Settings. (#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[Release notes])
