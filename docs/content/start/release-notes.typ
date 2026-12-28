#import "/components.typ": *

#title[Release notes]

Release history across the whole suite, newest first. Each app also has its own changelog: #link("/docs/core/changelog")[Core], #link("/docs/bar/changelog")[Bar], #link("/docs/screen-capture/changelog")[Screen Capture], #link("/docs/launcher/changelog")[Launcher], #link("/docs/settings/changelog")[Settings].

= 2026-12-28

== Remy'a Screen Capture v0.8.0 #badge("beta", "Beta")

- The interface follows the shared Remy'a language. Capture, recording and the color picker work as in v0.7.1.
- Requires Core `v0.7.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

== Remy'a Launcher v0.5.0 #badge("beta", "Beta")

- Customize the desktop shortcuts that open Launcher, clipboard history and characters, and the shortcuts used inside Launcher.
- The interface follows the shared Remy'a language.
- Requires Core `v0.7.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[Release notes], #link("/docs/launcher")[Launcher docs]

== Remy'a Bar v0.7.0 #badge("beta", "Beta")

- Hold a pill to edit the bar and Quick Settings together. Drag pills and groups, choose the centered group, and undo or redo those edits.
- The interface follows the shared Remy'a language. Tasks due after the upcoming range stay in a Later section.
- Requires Core `v0.7.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[Release notes], #link("/docs/bar")[Bar docs]

== Remy'a Core v0.7.0 #badge("beta", "Beta")

- Remy'a apps share one interface language. They follow the system language until you choose another.
- A shortcut can run when you release the key, including the left or right Super key on its own.
- Camera automatic brightness can measure every 1 to 120 minutes. A covered camera pauses those readings, and a dark room dims right away.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[Release notes], #link("/docs/core")[Core docs]

= 2026-12-26

== Remy'a Screen Capture v0.7.1 #badge("beta", "Beta")

- Capture overlays on multiple displays open much faster.
- Fast startup ignores display layout changes while idle, so the next capture still starts.
- Requires Core `v0.6.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

= 2026-12-22

== Remy'a Screen Capture v0.7.0 #badge("beta", "Beta")

- Scrolling capture can scroll by hand. Automatic scrolling keeps the pointer out of the shot and pauses while you use the pointer.
- The region overlay opens faster, and fast startup uses less idle memory.
- Requires Core `v0.6.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

== Remy'a Launcher v0.4.0 #badge("beta", "Beta")

- Grouped and natural-language dates, exchange rates that refresh when they are missing or stale, a search query that stays when you switch scopes, and symbols found by everyday and LaTeX names.
- Requires Core `v0.6.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[Release notes], #link("/docs/launcher")[Launcher docs]

== Remy'a Bar v0.6.0 #badge("beta", "Beta")

- Paste a clipboard image onto the shelf, edit staged text, and open a file's location. The Quick Settings brightness slider can turn automatic brightness on or off.
- Weather-matched colors follow the condition glyphs. Cloudy and fog keep the app theme.
- Requires Core `v0.6.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[Release notes], #link("/docs/bar")[Bar docs]

== Remy'a Core v0.6.0 #badge("beta", "Beta")

- Automatic brightness can follow the light on each supported display. It is off until you turn it on.
- Theme and appearance updates are less likely to stay blocked.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[Release notes], #link("/docs/core")[Core docs]

= 2026-12-16

== Remy'a Screen Capture v0.6.0 #badge("beta", "Beta")

- Measure distances and areas with the screen ruler. Choose a microphone before recording, name screenshot files from a pattern, and annotate with spotlights and rounded rectangles.
- Invalid settings are reported before capture starts.
- Requires Core `v0.5.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

== Remy'a Launcher v0.3.0 #badge("beta", "Beta")

- Date arithmetic, a calculation type you can pin, and calculator history that stays pinned. File results use shared icons and previews for SVG and raster images.
- Requires Core `v0.5.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[Release notes], #link("/docs/launcher")[Launcher docs]

== Remy'a Bar v0.5.0 #badge("beta", "Beta")

- Preview windows from a workspace pill and drag them onto another workspace. The shelf shows a file preview, and the hourly forecast charts precipitation with temperature.
- A Quick Settings tile opens the screen ruler when Screen Capture 0.6.0 is installed. If Bar settings already contain an `[actions]` table, add `ruler = ""`.
- Requires Core `v0.5.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[Release notes], #link("/docs/bar")[Bar docs]

== Remy'a Core v0.5.0 #badge("beta", "Beta")

- Managed snapshots follow a verified system change without writing it back to the desktop. Pending confirmations and failed writes stay put.
- Shared code themes, Material file icons, and image previews. Changed app registrations apply on the next request.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[Release notes], #link("/docs/core")[Core docs]

= 2026-12-14

== Remy'a Settings v0.1.0-dev.20261214.0 #badge("dev", "Dev")

- Shared code themes for light and dark, and a simpler notice when saved settings disagree with the system.
- Requires Core `v0.5.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[Release notes], #link("/docs/settings")[Settings docs]

= 2026-12-05

== Remy'a Bar v0.4.1 #badge("beta", "Beta")

- Fixed the Quick Settings Screen record and Color picker tiles with Screen Capture v0.5.0.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[Release notes], #link("/docs/bar")[Bar docs]

== Remy'a Screen Capture v0.5.0 #badge("beta", "Beta")

- Text and QR capture modes, a direct screenshot of the screen under the pointer, and color sampling inside the annotation editor.
- *Breaking:* `--record` and `--color-picker` are now the subcommands `record` and `color`. Update scripts and Hyprland keybindings. `--settings` and `--background` stay the same.
- Requires Core `v0.4.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

== Remy'a Launcher v0.2.0 #badge("beta", "Beta")

- Apps, files, bookmarks and browser history share one ranking. Right-click a result for its actions. Symbols use the same search as emoji.
- Requires Core `v0.4.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[Release notes], #link("/docs/launcher")[Launcher docs]

== Remy'a Bar v0.4.0 #badge("beta", "Beta")

- Timers, alarms and a stopwatch, plus a shelf for files, text and new downloads.
- Commands for the running bar (`timer`, `stopwatch`, `shelf`), shared time and date formats, and no cap on pinned AI providers.
- Requires Core `v0.4.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[Release notes], #link("/docs/bar")[Bar docs]

== Remy'a Settings v0.1.0-dev.20261204.0 #badge("dev", "Dev")

- Passkey and kiosk pages, shared font and time preferences, and keyboard navigation in search and between pages.
- Sound device profiles and ports, AppImage version rules, and clearer display sections.
- Requires Core `v0.4.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[Release notes], #link("/docs/settings")[Settings docs]

== Remy'a Core v0.4.0 #badge("beta", "Beta")

- Shared fonts and time formats, ranked settings search, USB security-key passkeys, and single-application kiosk sessions.
- The background service uses less memory after a reload.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[Release notes], #link("/docs/core")[Core docs]

= 2026-11-28

== Remy'a Screen Capture v0.4.2 #badge("beta", "Beta")

- A display layout change, or closing a selection, releases the capture lock so the next screenshot can start.
- Requires Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

= 2026-11-27

== Remy'a Launcher v0.1.1 #badge("beta", "Beta")

- In resident mode, the first key after reopening Launcher is no longer dropped.
- Requires Core `v0.3.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[Release notes], #link("/docs/launcher")[Launcher docs]

== Remy'a Screen Capture v0.4.1 #badge("beta", "Beta")

- In resident mode, the screenshot shortcut could show the previous selection and its action buttons.
- Requires Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

== Remy'a Screen Capture v0.4.0 #badge("beta", "Beta")

- Optional resident startup (`--background`) and a new *Startup* settings page.
- Sharper multi-output previews, a dedicated color-picker mode, display-confined region dragging with pointer hints beside the loupe, quick *Copy* / *Edit* / *Scan QR* actions after selecting, and a docked recording toolbar handle.
- Requires Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

== Remy'a Launcher v0.1.0 #badge("beta", "Beta")

- Graduated from Dev to Beta, with prebuilt and source AUR packages (`remya-launcher-bin`, `remya-launcher`).
- Configurable resident startup (`top.remya.launcher.gui.service`), direct Characters mode (`--characters`), chemistry molar mass and concentration calculations, persistent web history favicons, and unified MD3E settings controls.
- Requires Core `v0.3.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[Release notes], #link("/docs/launcher")[Launcher docs]

== Remy'a Bar v0.3.0 #badge("beta", "Beta")

- Weather pill and forecast panel, read-only Google Calendar and Google Tasks inside the clock card, and optional Google account and avatar sync.
- Redesigned row-based Layout settings, System card refresh/history options, redesigned grouped notifications with alert-side choice and clear-critical action, draggable volume/brightness OSD sliders with output-scoped dimming, and Quick Settings / on-screen keyboard shortcuts to Launcher.
- Requires Core `v0.3.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[Release notes], #link("/docs/bar")[Bar docs]

== Remy'a Settings v0.1.0-dev.20261126.0 #badge("dev", "Dev")

- Adopted unified MD3E choice controls from `remya_ui`, synced camera preview dependencies with Core `v0.3.0`, and added NixOS development shell support.
- Requires Core `v0.3.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[Release notes], #link("/docs/settings")[Settings docs]

== Remy'a Core v0.3.0 #badge("beta", "Beta")

- Shared Google account authorization stored in the system keyring, Google avatar sync, and read-only Google Calendar and Google Tasks support in the daemon, D-Bus API, and CLI.
- Output-scoped display dimming with safe brightness floors and unified MD3E choice controls in `remya_ui`.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[Release notes], #link("/docs/core")[Core docs]

= 2026-11-18

== Remy'a Bar v0.2.1 #badge("beta", "Beta")

- Volume, mute and brightness indicators now show while an app is fullscreen.
- Requires Core `v0.2.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[Release notes], #link("/docs/bar")[Bar docs]

== Remy'a Screen Capture v0.3.0 #badge("beta", "Beta")

- The shared Material theme now applies before the capture, editor and settings windows open.
- Smoother image editing, frame-by-frame stepping and trimming in the video editor, audio toggles in the recording controls, faster toolbar dragging, and time limits so a stuck capture step can't hang the app.
- Requires Core `v0.2.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[Release notes], #link("/docs/screen-capture")[Screen Capture docs]

== Remy'a Launcher v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- First versioned development release: apps, file search (by name and content, with previews and actions), web search with optional browser bookmarks and history, a window switcher, a calculator, offline emoji (Emoji 18) and symbols, and clipboard history.
- Requires Core `v0.2.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Release notes], #link("/docs/launcher")[Launcher docs]

== Remy'a Bar v0.2.0 #badge("beta", "Beta")

- The bar can now sit at the top or bottom of the screen (*Bar Settings → Layout*), with animated layout changes.
- Shared Material theme and profile picture editing, animated volume and brightness indicators, and recovery when a display is reconnected.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[Release notes], #link("/docs/bar")[Bar docs]

== Remy'a Settings v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- Shared Material theme and profile picture editing, choosing which display a touchscreen controls, and a read-only view of disk encryption status.
- More reliable refreshing of live system values and app icons.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[Release notes], #link("/docs/settings")[Settings docs]

== Remy'a Core v0.2.0 #badge("beta", "Beta")

- Shared Material theme and profile picture for all apps, touchscreen-to-display mapping, read-only disk encryption status, time limits on credential prompts, and automatic reconnection for apps.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[Release notes], #link("/docs/core")[Core docs]

= 2026-11-14

== Remy'a Screen Capture v0.2.0 #badge("beta", "Beta")

- A dedicated settings window, and the screen now freezes while the capture overlay opens.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[Release notes]

== Remy'a Bar v0.1.0 #badge("beta", "Beta")

- First beta, now built on Core, with its own settings window and on-screen indicators for system events.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[Release notes]

== Remy'a Settings v0.1.0-dev.20261114.0 #badge("dev", "Dev")

- Rebuilt on top of Core: Settings is now a lightweight window you can close at any time, and it lists your installed Remy'a apps.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[Release notes]

== Remy'a Core v0.1.0 #badge("beta", "Beta")

- First beta of the shared background service, with the `remya` command-line tool and a system update helper.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[Release notes]

= 2026-11-13

== Remy'a Screen Capture v0.1.0 #badge("beta", "Beta")

- First beta: region, window and scrolling screenshots, an annotation editor, screen recording with live drawing, a video trimmer and export, and a color picker.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[Release notes]

== Remy'a Settings v0.1.0-dev.20261113.0 #badge("dev", "Dev")

- Printer management, Hyprland window rules and session variables, on-screen indicator placement, and Launcher clipboard settings.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[Release notes]

= 2026-11-11

== Remy'a Bar v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- Notification history that survives restarts, CodexBar AI usage rings and card, and recovery after display changes or suspend.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[Release notes]

== Remy'a Settings v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- Redesigned AI page, more desktop, appearance and language controls, and safer theme pack installation.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[Release notes]

= 2026-11-09

== Remy'a Bar v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- First development preview: a bar on every monitor with workspaces, media, tray, clock, power and resource cards, NVIDIA GPU stats, and Quick Settings.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[Release notes]

== Remy'a Settings v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- First development preview covering displays, background, power, input devices, themes and multitasking.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[Release notes]
