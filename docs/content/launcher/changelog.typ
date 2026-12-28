#import "/components.typ": *

#title[Changelog]

= v0.5.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Global shortcuts for opening Launcher, clipboard history and characters can be changed in Settings. A tap of Super on its own is recorded as a release shortcut. Launcher does not install those bindings itself.
- Shortcuts used inside Launcher can be changed, cleared or reset. The previous combinations stay the defaults. #kbd("Alt") + #kbd("1")–#kbd("9"), scope prefixes, #kbd("Right") completion and #kbd("Tab") for web engines stay fixed.
- The interface follows the shared Remy'a language. The Language page writes that shared choice, so it applies to every Remy'a app.
- Russian and Ukrainian clipboard limit hints use the correct plural for counts such as 1 and 21.
- Requires Remy'a Core `v0.7.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[Release notes on GitHub]

= v0.4.0 #release-date("2026-12-22") #badge("beta", "Beta")

- Calculator accepts grouped and natural-language dates, including parentheses, month names, phrases such as `3 days ago` and `in 2 weeks`, and Chinese forms. The same readings appear in All when the query is clearly a date calculation.
- Missing or stale exchange rates refresh once per session. Currency results show flags, put `approx.` after a rounded amount, and list the rate and ECB date on two lines. Refresh remains available if an update fails.
- Switching scopes with #kbd("Ctrl") + a number keeps the current query.
- Symbols can be found by everyday names and LaTeX commands, such as `in`, `belong to` or `\in` for ∈. An exact symbol name ranks above emoji that only contain that word.
- Requires Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[Release notes on GitHub]

= v0.3.0 #release-date("2026-12-16") #badge("beta", "Beta")

- Date arithmetic: add or subtract a duration, compare two dates, and convert a time between zones.
- Pin a calculation type (Math, Units, Currency, Date or Bits) so the next input stays in that type. Pinned history entries stay pinned after Launcher is closed and opened again.
- File results use the shared Material file icons. Previews include SVG and raster images.
- Requires Remy'a Core `v0.5.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[Release notes on GitHub]

= v0.2.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Applications, files, bookmarks and browser history share one ranking, so *All* shows the most relevant result first.
- Right-click a result to open its actions.
- Each result kind has its own glyph shape.
- Symbols share the generated emoji catalog and its search.
- Copying a character, or a calculator answer, closes Launcher when the clipboard service stores the copy.
- Requires Remy'a Core `v0.4.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[Release notes on GitHub]

= v0.1.1 #release-date("2026-11-27") #badge("beta", "Beta")

- In resident mode, the first #kbd("Esc"), #kbd("Enter") or other key after reopening Launcher is no longer dropped.
- Still built against Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[Release notes on GitHub]

= v0.1.0 #release-date("2026-11-27") #badge("beta", "Beta")

- First Beta release, built against Remy'a Core `v0.3.0`.
- Configurable resident startup (`--background` and `top.remya.launcher.gui.service`), controlled by *Startup mode* in Settings.
- Direct Chars entry point (`remya_launcher --characters` and #kbd("Ctrl") + #kbd("8")) with unified *All*, *Emoji* and *Symbols* filters.
- Chemistry calculations in Calculator: molar mass and concentration conversions.
- Aligned scope shortcuts and navigation (#kbd("Ctrl") + #kbd("1") for All, #kbd("Ctrl") + #kbd("2") for Apps, #kbd("Ctrl") + #kbd("8") for Chars; #kbd("Right") for file path and URL completion; #kbd("Tab") to cycle Web search engines).
- Persistent Web history favicons across sessions.
- Unified Material Design 3 Expressive choice controls in Files and Web settings.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[Release notes on GitHub]

= v0.1.0-dev.20261118.0 #release-date("2026-11-18") #badge("dev", "Dev")

- First versioned development release.
- All & Apps search, and a Windows switcher.
- Files: name and content search, previews and actions.
- Web: opt-in browser profiles and search engine keywords.
- Calculator, offline Emoji 18 & Symbols, and clipboard history.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Release notes on GitHub]
