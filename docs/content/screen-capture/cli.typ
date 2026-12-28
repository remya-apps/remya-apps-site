#import "/components.typ": *

#title[Command line]

The executable is `remya_screen_capture`, installed to `~/.local/bin`. Capture actions are subcommands. With no command, Screen Capture opens region mode. `--record`, `--color-picker` and `--mode color` are no longer accepted.

#table(
  columns: 2,
  table.header([Command], [Action]),
  [`remya_screen_capture` / `region`], [Open the region overlay. Left-drag, then Copy, Edit or Scrolling. Scrolling can be automatic or by hand. Click copies the full screen.],
  [`remya_screen_capture window`], [Open the overlay in window mode.],
  [`remya_screen_capture text`], [Select a region and copy its text, or click a window.],
  [`remya_screen_capture qr`], [Select a region and scan its QR codes, or click a window.],
  [`remya_screen_capture screen`], [Capture the screen under the pointer and show the result bar. No selection overlay.],
  [`remya_screen_capture record`], [Open recording region setup, or toggle the active recording session.],
  [`remya_screen_capture color`], [Launch directly in color picker mode.],
  [`remya_screen_capture ruler`], [Measure distances and areas on the screen under the pointer.],
  [`remya_screen_capture --settings [page]`], [Open settings, optionally on a page: `recording`, `color-picker`, `text-recognition`, `screenshot`, `startup`, `language`, or `material-theme`.],
  [`remya_screen_capture --background`], [Start the resident warm process used by `top.remya.screen_capture.gui.service` when fast startup is enabled.],
)

`--background` cannot be combined with a command or `--settings`. An unknown command or settings page exits with status 64.
