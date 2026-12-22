#import "/components.typ": *

#title[Get started]

Remy'a Apps is a suite of Material Design 3 Expressive desktop apps for Hyprland. Each app is installed and runs on its own, so you can pick only the ones you want.

= The apps

- #link("/docs/bar")[*Bar*] — a status bar with workspaces, media, system monitor, timers, a shelf, AI usage, notifications, on-screen volume and brightness indicators, and Quick Settings.
- #link("/docs/screen-capture")[*Screen Capture*] — screenshots (including scrolling capture, automatic or by hand, and the current screen), offline text recognition, QR scanning, an annotation editor, screen recording with a trimmer, a color picker, and a screen ruler.
- #link("/docs/launcher")[*Launcher*] — a keyboard-first launcher for apps, files, web search, open windows, a calculator (including dates and currencies), emoji and symbols, and clipboard history.
- #link("/docs/settings")[*Settings*] — a system settings app for your desktop, plus a shortcut to every installed Remy'a app's own settings.

Every app also needs *Remy'a Core*. You don't choose it like the apps above: it is a small background service installed once alongside any app, and it keeps your theme, account and settings in sync between them. See #link("/docs/core")[Core] for details.

= Requirements

- Arch Linux, NixOS or another Linux distribution on a 64-bit PC (`x86_64`).
- A Hyprland session.
- On Arch Linux, an AUR helper such as `paru` or `yay`. On NixOS, a flake-based system configuration. On other distributions, you install from the downloadable release archives.

= Maturity

#note[
  The suite is young and maturity varies by app. Core, Bar, Screen Capture and Launcher are in *Beta*. Settings is a *Dev* preview. Expect rough edges, and always install or update Core before the apps.
]

= Next steps

- #link("/docs/start/install")[Install] the apps you want.
- Read the #link("/docs/start/release-notes")[release notes] for what changed recently.
