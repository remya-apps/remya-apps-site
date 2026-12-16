#import "/components.typ": *

#title[Benchmark]

The release benchmark times how fast Launcher opens, and what the prewarmed process costs while it is idle. A release is not published unless the installed bundle passes. The Performance line in the README is this result.

= Why

Launcher can start on demand, or stay resident so the next keystroke opens a window that is already warm. Both modes have to stay fast, and the resident process has to stay small, because it runs for the whole session. The check uses the real overlay on Hyprland. It is not a widget test.

= How it is measured

`benchmark/run.py` in the Launcher repository owns the limits. The timing and sampling code is shared and lives in Remya Core under `tool/benchmark/`. The script measures `~/.local/bin/remya_launcher` from the installed release.

Startup is the median of 10 opens after one discarded warm-up. The clock starts before the command is launched and stops when the launcher window has committed Flutter content at its final size. That moment is read from the Wayland protocol log (`WAYLAND_DEBUG`), so it does not include the compositor's later presentation delay. A layer counts only after its parent is mapped and the Flutter subsurface has a buffer of the configured size. GTK's first transparent parent, and a buffer that still has the old size, do not stop the clock.

- *On demand* runs `remya_launcher --toggle` with fast startup off. Each open is a new process.
- *Resident* is the same command with fast startup on. A prewarmed process answers, and the window is closed with another `--toggle`.
- *Memory* is the median PSS of that prewarmed process and its children over 60 idle seconds, taken after three opens and closes.
- *CPU* is the mean CPU of the `top.remya.launcher.gui.service` cgroup in the same window, as a percentage of one core.

The run switches the `resident-startup` preference and restores it, and the prewarm unit, when it finishes. Close Launcher before starting. The windows open and close for several minutes, so leave the keyboard and pointer alone.

Run it on AC power, in the usual Hyprland session, with the usual displays, and with no build or other heavy work. Compare results only between runs with the same displays.

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.3.0

Measured on 2026-12-16 on an Intel Core Ultra 7 255H with 3 displays. The run passed. Each startup figure is the median of 10 opens.

#table(
  columns: 4,
  table.header([Metric], [Result], [Limit], [What it is]),
  [On demand], [455 ms], [600 ms], [A new process each open, fast startup off.],
  [Resident], [106 ms], [150 ms], [The prewarmed process answers.],
  [Memory], [136 MiB], [170 MiB], [Median PSS of the prewarmed app over 60 idle seconds.],
  [CPU], [0.1% of one core], [1%], [Mean CPU of the prewarm unit in that window.],
)

Launcher opens in 106 ms with fast startup, which keeps 136 MiB resident at 0.1% of one CPU core while idle, or in 455 ms on demand.

The committed record is #link("https://github.com/remya-apps/remya-launcher/blob/v0.3.0/benchmark/results/0.3.0.json")[`benchmark/results/0.3.0.json`], including each sample and the bundle SHA-256.

Setup and the other checks are on the #link("/docs/launcher/development")[development] page.
