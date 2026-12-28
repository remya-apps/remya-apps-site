#import "/components.typ": *

#title[Command line]

The executable is `remya_bar`, installed to `~/.local/bin`.

= Commands and flags

#table(
  columns: 2,
  table.header([Command], [Behavior]),
  [`remya_bar`], [Start Remy'a Bar across all connected monitors, or activate the already running instance.],
  [`remya_bar --settings [page]`], [Open the standalone settings window, optionally jumping straight to a page ID listed below.],
  [`remya_bar timer`], [List countdowns, or add one with a duration (timer) or a clock time (alarm). `pause`, `resume`, `cancel`, `snooze`, `pin` and `wait` control the running bar.],
  [`remya_bar stopwatch`], [Start, toggle, lap or reset the stopwatch. With no verb, print whether it is running.],
  [`remya_bar shelf`], [List staged files and text. `add`, `copy`, `open`, `rm`, `clear`, `paste` and `show` manage the shelf. `paste` stages files, text, or a clipboard image.],
)

Timer, stopwatch and shelf commands talk to the bar that is already running. They do not start it. If Bar is not running they exit with "Remy'a Bar is not running".

= Settings page IDs

#table(
  columns: 2,
  table.header([Page ID], [Page]),
  [`layout`], [Layout],
  [`sidebar`], [Quick Settings tiles and optional custom commands],
  [`osd`], [On-screen display (includes minimum `hyprsunset` gamma)],
  [`weather`], [Weather],
  [`calendar`], [Calendar],
  [`notifications`], [Notifications],
  [`ai-ring`], [AI quota rings],
  [`tasks`], [Tasks],
  [`language`], [Shared interface language],
  [`material-theme`], [Shared Material theme (synced via Core)],
  [`account`], [Google account and shared profile picture],
  [`formats`], [Time and date formats, shared with other Remy'a apps],
)

= D-Bus shortcut signals

Bar listens on the session bus at object path `/top/remya/bar` for signals on the `top.remya.bar.Shortcuts` interface. Each signal takes the Hyprland instance signature (`$HYPRLAND_INSTANCE_SIGNATURE`) as its argument:

#table(
  columns: 2,
  table.header([Signal], [Effect]),
  [`ToggleSidebar`], [Toggle the Quick Settings sidebar],
  [`VolumeUp` / `VolumeDown`], [Change volume and show the OSD],
  [`VolumeMute`], [Toggle mute and show the OSD],
  [`BrightnessUp` / `BrightnessDown`], [Change brightness and show the OSD],
)

Example:

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

See #link("/docs/bar/install")[Install & update] for ready-to-use Hyprland keybindings.
