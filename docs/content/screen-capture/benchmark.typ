#import "/components.typ": *

#title[Benchmark]

The release benchmark times how fast the region overlay opens, and what the prewarmed process costs while it is idle. A release is not published unless the installed bundle passes. The Performance line in the README is this result.

= Why

A screenshot shortcut is only useful if the overlay is up before the thing on screen changes. Screen Capture can start on demand or stay resident. The resident process also has to stay small, because it waits for the next shortcut. The check opens the real region overlay on every connected display. It does not record video or run the editor.

= How it is measured

`benchmark/run.py` in the Screen Capture repository owns the limits. The timing and sampling code is shared and lives in Remya Core under `tool/benchmark/`. The script measures the installed `~/.local/bin/remya_screen_capture`.

Startup is the median of 10 opens after one discarded warm-up. The clock starts before the command is launched and stops when the region overlay on every display has committed Flutter content at its final size. That moment is read from the Wayland protocol log, so it does not include the compositor's later presentation delay. A layer counts only after its parent is mapped and the Flutter subsurface has a buffer of the configured size.

- *On demand* runs `remya_screen_capture region` with fast startup off. Each open is a new process. Escape closes it.
- *Resident* is the same command with fast startup on. The prewarmed process answers.
- *Memory* is the median PSS of that prewarmed process and its children over 60 idle seconds, taken after three opens and closes.
- *CPU* is the mean CPU of the `top.remya.screen_capture.gui.service` cgroup in the same window, as a percentage of one core.

The run switches `resident-startup` and restores it, and the prewarm unit, when it finishes. Close Screen Capture before starting. Overlays open and close for several minutes, so leave the keyboard and pointer alone.

Run it on AC power, in the usual Hyprland session, with the usual displays, and with no build or other heavy work. Compare results only between runs with the same displays. Because the clock waits for every output, a different monitor layout is a different measurement.

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.8.0

Measured on 2026-12-28 on an Intel Core Ultra 7 255H with 3 displays. Each startup figure is the median of 10 opens. Limits for this release are 500 ms, 100 MiB and 1% CPU.

#table(
  columns: 4,
  table.header([Metric], [Result], [Limit], [What it is]),
  [On demand], [371 ms], [500 ms], [A new process each open, fast startup off.],
  [Resident], [201 ms], [500 ms], [The prewarmed process answers, on every display.],
  [Memory], [74 MiB], [100 MiB], [Median PSS of the prewarmed app over 60 idle seconds.],
  [CPU], [0.1% of one core], [1%], [Mean CPU of the prewarm unit in that window.],
)

The region overlay opens in 201 ms with fast startup, which keeps 74 MiB resident at 0.1% of one CPU core while idle, or in 371 ms on demand.

The committed record is #link("https://github.com/remya-apps/remya-screen-capture/blob/v0.8.0/benchmark/results/0.8.0.json")[`benchmark/results/0.8.0.json`], including each sample and the bundle SHA-256.

Setup and the other checks are on the #link("/docs/screen-capture/development")[development] page.
