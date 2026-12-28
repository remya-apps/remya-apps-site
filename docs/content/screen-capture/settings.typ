#import "/components.typ": *

#title[Settings]

Open Screen Capture settings from the *Settings* action of its app entry, or run:

#raw("remya_screen_capture --settings", block: true, lang: "fish")

= Screenshots

The file name used when a screenshot is saved. The default is `Screenshot_{date}_{time}`. A name can also use `{year}`, `{month}`, `{day}`, `{hour}`, `{minute}`, `{second}`, `{width}` and `{height}`. It cannot contain `/`, and it can be at most 200 characters.

= Recording

Whether system audio, the microphone, and the mouse cursor are recorded by default. The microphone itself is chosen in the recording setup bar.

= Color picker

- *After picking*: copy and open, copy only, or open only.
- *Formats*: the default format, which formats you can cycle through, and uppercase output.
- *History*: how many picked colors to keep (0–128).

= Text recognition

- *After recognition*: copy and show the result, copy only, or open the panel without copying.
- *Text layout*: Auto, Lines, Paragraph or Code. Auto uses Code for monospaced text and Lines otherwise.
- *Restore code symbols*: in Code layout, turn ligatures and full-width punctuation back into ASCII.
- *Model*: Fast, Balanced (default) or Accurate. Models download on demand.
- *Download source*: Hugging Face or ModelScope. If one source cannot be reached, the other is used.

= Startup

Choose between *Fast startup* (default) and *On demand*. Fast startup keeps Screen Capture ready in the background so capture overlays open immediately.

= Language

The interface language is shared with your other Remy'a apps through #link("/docs/core")[Remy'a Core]. Choose from 20 languages, or keep the system language. The choice applies to every Remy'a app.

= Theme

The Material theme is shared with your other Remy'a apps through #link("/docs/core")[Remy'a Core].

#note[
  If a saved setting is invalid, Screen Capture shows the problem in a window before capture starts. Fix the setting, then run the same command again.
]
