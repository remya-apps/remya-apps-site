#import "/components.typ": *

#title[Screenshots & editing]

= Take a screenshot

Press your screenshot shortcut. The screen freezes right away, so open menus and hover effects stay exactly as they were. Then choose what to capture:

- *Region*: left-drag to select any area (stays confined to the starting display), or click to capture the full screen. Pointer hints appear beside the color loupe.
- *Window*: pick a single window. Click copies it, and #kbd("Enter") opens it in the editor.
- *Text*: drag copies recognized text. Click reads the window under the pointer, or the whole screen if there is no window. Hold #kbd("Shift") to adjust the selection, then choose *Extract text*.
- *QR code*: drag scans immediately. Click scans the window. Decoded text is copied, and a single `http` or `https` link offers *Open*. Hold #kbd("Shift"), then *Scan QR*, to adjust first.
- *Scrolling*: select a region, then choose *Scrolling*. Screen Capture can scroll the page for you, or you can scroll by hand, and it joins the parts into one tall image.

Press #kbd("Tab") to cycle Region, Window, Text and QR code. After left-dragging a region, choose *Copy* (#kbd("Ctrl") + #kbd("C")), *Edit* (#kbd("Enter")), or *Scrolling*.

`remya_screen_capture screen` captures the display under the pointer and opens the result bar (copy, save or edit) without the overlay.

To fine-tune a selection, hold #kbd("Shift") while dragging to keep the aspect ratio, move its edges by 1 pixel with the arrow keys, or by 10 pixels with #kbd("Shift") + arrow keys.

= Scrolling capture

After you choose *Scrolling*, the panel starts in automatic mode. The overlay keeps the pointer out of the shot. Click in the selection to choose where the wheel turns. If you move or use the pointer, automatic scrolling pauses until you stop.

Choose *Scroll by hand*, or press #kbd("M"), to scroll the page yourself. Scroll down in the selection. If you scroll too far, scroll back a little until the content lines up again. Press #kbd("M") again to return to automatic scrolling.

Press #kbd("Enter") or choose *Done* to keep the image. #kbd("Esc") goes back.

= Annotate and crop

After capturing, the image opens in the built-in editor. Draw annotations, crop, then copy the result to the clipboard or save it to your Pictures folder. The saved name follows the pattern in #link("/docs/screen-capture/settings#screenshots")[Settings] (the default is `Screenshot_{date}_{time}`). The color control can sample a pixel from the screenshot, with a loupe and HEX, RGB, HSL or OKLCH. Text annotations pick a font from a list that draws each family in its own typeface. Spotlights dim the rest of the image around a shape, and rounded rectangles join the rectangle tool.

#table(
  columns: 2,
  table.header([Shortcut], [Action]),
  [#kbd("Ctrl") + #kbd("Z") / #kbd("Ctrl") + #kbd("Y")], [Undo / redo an annotation or crop.],
  [#kbd("Ctrl") + #kbd("C") / #kbd("Ctrl") + #kbd("S")], [Copy the image / save it to Pictures.],
  [#kbd("Ctrl") + #kbd("D")], [Duplicate the selection.],
  [#kbd("[") / #kbd("]")], [Make the brush or stroke smaller / larger.],
  [#kbd("Ctrl") + #kbd("+") / #kbd("-") / #kbd("0") / #kbd("1")], [Zoom in, zoom out, fit to window, or show at 100%.],
  [#kbd("Space") + drag], [Move around a zoomed image.],
  [#kbd("Enter") / #kbd("Delete")], [Apply the crop / delete the selected annotation.],
  [#kbd("Esc")], [Cancel the current tool or close the editor.],
)
