#import "/components.typ": *

#title[Benchmark]

Core has two different measurements. The reload check belongs to Core itself. The startup and residency check is the shared code that Bar, Launcher and Screen Capture run for each release.

= Reload memory

`benchmark/reload_memory.py` looks for memory that `remyad` keeps gaining every time it reloads. A daemon that grows on each reload will not show up in a single idle sample.

The script builds nothing. Point it at a release build of `remyad` and `remya` (by default `target/release`). Each run starts the daemon inside `dbus-run-session` with a temporary home, so it does not read or write your real configuration. It warms up with one `remya reload`, reads PSS, anonymous PSS and file PSS from `/proc/<pid>/smaps_rollup`, then repeats `remya reload` and reads again.

The default is 3 reloads after the warmup. The run fails when PSS growth reaches 5120 KiB (5 MiB). `--trend` prints the per-reload series instead, with 16 reloads and 0.7 seconds between them. `--json` prints the samples for a comparison.

#raw("cargo build --release\npython benchmark/reload_memory.py --runs 3", block: true, lang: "fish")

There is no versioned result file for this check. It is a pass or fail against the growth limit, not a published idle budget. GUI apps publish their own results. See #link("/docs/bar/benchmark")[Bar], #link("/docs/launcher/benchmark")[Launcher] and #link("/docs/screen-capture/benchmark")[Screen Capture].

= Shared startup and residency code

`tool/benchmark/` is what those apps import. It does two jobs:

- *Startup.* A Wayland debug log is parsed until the app's layer surface has mapped and its Flutter subsurface has a buffer of the configured size. The clock starts before the process is launched and stops at that commit. The compositor's presentation delay is not included. The first open of each mode is discarded. The reported time is the median of the next 10.
- *Residency.* For a running systemd user unit, PSS is summed over the main process and its children (resident set size if a child refuses to be dumped). CPU is the cgroup's `cpu.stat` usage over the same window, divided so that one busy core is 100%. The run fails if the unit restarts mid-sample.

Each app's `benchmark/run.py` chooses the command, the systemd unit, the limits and the summary sentence. A release candidate is not published without a passing result for that bundle. The method and the current numbers are on each app's benchmark page.
