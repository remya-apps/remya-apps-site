#import "/components.typ": *

#title[Benchmark]

The release benchmark checks that an installed Bar stays inside a memory and CPU budget while it is idle on a real Hyprland session. A release is not published unless that bundle passes. The Performance line in the README is this result.

= Why

Bar starts with the graphical session and stays running, so a release that quietly uses more memory or CPU shows up here. The check does not time popup animation or the first launch. The bar is already up, and the question is what it costs while you are not using it.

= How it is measured

`benchmark/run.py` in the Bar repository owns the limits. The sampling code is shared with the other Remya apps and lives in Remya Core under `tool/benchmark/`. The script measures the installed release command, `~/.local/bin/remya_bar`, not a debug build.

- It waits two minutes so the first weather, AI usage and account refreshes can finish.
- For the next five minutes it samples the proportional set size (PSS) of the bar and its child processes, and the CPU time of the `top.remya.bar.service` cgroup.
- Memory is the median PSS, in MiB. A child that refuses to be dumped falls back to resident set size.
- CPU is the cgroup's mean over that window, as a percentage of one core. 100% means one core is busy the whole time.
- The run fails when either value is over its limit. If the service restarts during the window, the run fails instead of reporting a mixed sample.

Run it on AC power, in the Hyprland session you actually use, with the usual displays, and with no build or other heavy work. Leave the bar and its panels alone. Compare results only between runs with the same displays.

#raw("python benchmark/run.py", block: true, lang: "fish")

`python benchmark/run.py --output result.json` writes the same record the release commits.

= v0.5.0

Measured on 2026-12-16 on an Intel Core Ultra 7 255H with 3 displays. The run passed.

#table(
  columns: 4,
  table.header([Metric], [Result], [Limit], [What it is]),
  [Memory], [274 MiB], [375 MiB], [Median PSS of the bar and its children over five idle minutes.],
  [CPU], [5.6% of one core], [16%], [Mean CPU of `top.remya.bar.service` in the same window.],
)

The resident bar uses 274 MiB and 5.6% of one CPU core while idle.

The committed record is #link("https://github.com/remya-apps/remya-bar/blob/v0.5.0/benchmark/results/0.5.0.json")[`benchmark/results/0.5.0.json`]. It includes the SHA-256 of the measured bundle, so the number stays tied to that archive.

Setup and the other checks are on the #link("/docs/bar/development")[development] page.
