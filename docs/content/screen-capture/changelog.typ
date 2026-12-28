#import "/components.typ": *

#title[Changelog]

= v0.8.0 #release-date("2026-12-28") #badge("beta", "Beta")

- The interface follows the shared Remy'a language. Choose from 20 languages, or keep the system language. The Language settings page applies the choice to every Remy'a app.
- Capture, recording, editing, OCR, the ruler, the command line and saved preferences behave as in `v0.7.1`.
- Requires Remy'a Core `v0.7.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[Release notes on GitHub]

= v0.7.1 #release-date("2026-12-26") #badge("beta", "Beta")

- Capture overlays on multiple displays open much faster.
- Fast startup ignores display layout changes that happen while idle, so the next capture still starts.
- Requires Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[Release notes on GitHub]

= v0.7.0 #release-date("2026-12-22") #badge("beta", "Beta")

- Scrolling capture can scroll by hand. Press #kbd("M") or choose *Scroll by hand*, scroll the page, then *Done*.
- Automatic scrolling keeps the pointer out of the capture, pauses while you use the pointer, and lets you click where the wheel should turn.
- The region overlay opens faster. Fast startup keeps less memory while idle.
- Requires Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[Release notes on GitHub]

= v0.6.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *Screen ruler*: `remya_screen_capture ruler` measures distances and areas. It snaps to nearby edges, and on a scaled display it can report logical or physical pixels.
- Choose the microphone in the recording setup bar before a recording starts.
- Screenshot file names follow a pattern. The default is `Screenshot_{date}_{time}`.
- The annotation editor adds spotlights and rounded rectangles.
- If a saved setting is invalid, Screen Capture reports it before capture starts.
- Requires Remy'a Core `v0.5.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[Release notes on GitHub]

= v0.5.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Text and QR capture modes copy recognized text or decoded QR codes from a region or a window. Text recognition is offline (PP-OCRv6), with Fast, Balanced and Accurate models.
- `remya_screen_capture screen` captures the screen under the pointer and shows the result bar, without the selection overlay.
- The annotation editor samples colors from the screenshot and previews each font in its own typeface.
- *Breaking:* capture actions are subcommands. `remya_screen_capture --record` is now `remya_screen_capture record`, and `remya_screen_capture --color-picker` is now `remya_screen_capture color`. Update scripts and Hyprland keybindings. `--settings [page]` and `--background` are unchanged. New commands: `window`, `text`, `qr` and `screen` (`region` is still the default).
- Dismissing a capture releases its overlay surfaces.
- Requires Remy'a Core `v0.4.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[Release notes on GitHub]

= v0.4.2 #release-date("2026-11-28") #badge("beta", "Beta")

- A display layout change cancels an in-progress screenshot and releases the capture lock.
- Closing a selection releases the lock before clipboard work, so the next screenshot is not blocked.
- Native window changes wait until GTK has finished drawing.
- After the capture backend fails to start, the screenshot shortcut can retry.
- Requires Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[Release notes on GitHub]

= v0.4.1 #release-date("2026-11-27") #badge("beta", "Beta")

- In resident mode, the screenshot shortcut could show the previous screenshot's selection and action buttons.
- Requires Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[Release notes on GitHub]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Optional fast startup (`resident-startup`, enabled by default) via `top.remya.screen_capture.gui.service` (`--background`) so capture overlays open immediately.
- Left-drag selections now offer both *Copy* (`Ctrl+C`) and *Edit* (`Enter`), while right-drag selections and right-clicks open selection tools with *Scan QR* (copies decoded text and offers to open `http`/`https` links).
- Sharp multi-output previews, separated color picker mode, and region drags confined to the starting display.
- Pointer hints beside the loupe in region mode, immediate `Esc` handling on overlay focus, resize cursors on editor selection handles, Hyprland named workspace support, and a handle for the docked recording toolbar.
- Settings updated to use unified MD3E choice controls from `remya_ui` (requires Remy'a Core `v0.3.0`).
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[Release notes on GitHub]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- The shared Material theme is now applied before the capture, editor and settings windows appear.
- Smoother image editing, plus frame stepping and trim handles in the video editor timeline.
- Clearer audio switches in the recording toolbar and smoother toolbar dragging.
- Capture recovers more reliably when a helper stops responding.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[Release notes on GitHub]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- New dedicated settings window (`remya_screen_capture --settings`); recording and color picker preferences are now kept by Remy'a Core.
- The screen now freezes while the capture overlay starts.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[Release notes on GitHub]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- First beta: region, window and scrolling screenshots, annotation editor, screen recording with live drawing, video trimmer and export, and color picker.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[Release notes on GitHub]
