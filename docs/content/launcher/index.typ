#import "/components.typ": *

#title[Overview]

Remy'a Launcher is a keyboard-first launcher for Hyprland. One search box finds apps, files, browser bookmarks and history, and open windows, and doubles as a calculator, an emoji picker, and your clipboard history.

#warning[
  Launcher is in *Beta*. It needs #link("/docs/core")[Remy'a Core] installed alongside it, and shortcuts or behavior may still evolve.
]

#showcase("/showcase/launcher/launcher-all.svg", "Launcher search mixing apps, files and calculations", caption: [One search box ranks apps, files, pages and calculations together.])

= Highlights

- *Apps and windows*: launch apps, jump to their open windows, or switch between Hyprland windows.
- *Files*: search by name or inside files, with shared file icons, a live preview (including SVG and raster images) and quick actions.
- *Web*: open bookmarks and history from Firefox and Chromium (opt-in), or search the web with keywords.
- *Calculator*: math, units, chemistry, grouped and spoken dates, time zones and exchange rates, all on your machine. Missing or stale rates refresh once per session. Pin a calculation type, and pin history entries so they stay after Launcher reopens.
- *Chars (Emoji & symbols)*: the full Emoji 18.0 set in 7 languages plus symbols, searchable offline by name, including everyday and LaTeX names.
- *Clipboard history*: everything you copy, including images, with pinning.
- *Optional fast startup*: keep Launcher resident in the background so it opens immediately.
- *Your language and shortcuts*: the interface follows the shared Remy'a language. Desktop and in-app shortcuts can be changed in Settings. The combinations below are the defaults.

Everything is reachable from the keyboard: switch scopes with #kbd("Ctrl") + #kbd("1")–#kbd("8") or a one-character prefix. Switching scopes with those shortcuts keeps the current query.

= Get started

+ #link("/docs/launcher/install")[Install Launcher] and #link("/docs/launcher/install#set-up-keyboard-bindings")[bind it to keys] in Hyprland.
+ Learn how to #link("/docs/launcher/search")[search and launch].
+ The #link("/docs/launcher/benchmark")[benchmark] times both startup modes and the resident memory of this release.
