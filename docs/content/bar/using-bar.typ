#import "/components.typ": *

#title[Using Bar]

Bar appears on every connected monitor, at the top or bottom edge. It adjusts by itself when you plug in or remove a monitor or change its scale, and hides behind fullscreen windows.

= Bar items

- *Workspaces*: shows active and occupied workspaces, the apps on them, the focused window, and workspaces that need attention. Scroll to switch workspace, use the back button to leave a special workspace, and right-click for an overview. Point at a workspace to preview its windows, and drag a window onto another workspace.
- *Current window & media*: the title and app of the focused window, plus media controls for whatever is playing. Long titles can scroll.
- *System resources*: live CPU, memory, network and GPU usage, including NVIDIA cards.
- *Clock & notifications*: time and date (seconds optional, following the shared Remy'a formats) and a count of unread notifications.
- *Timers*: the next countdown, alarm, or the stopwatch.
- *Shelf*: files, text, images and new downloads. Drag items onto the bar, or paste with #kbd("Ctrl") + #kbd("V") in the panel, including a clipboard image. The pill stays compact when the shelf is empty.
- *Tray*: icons and menus from apps running in the background. Menus stay compact and scroll when long. Apps you rarely need can be folded away.
- *Weather*: current weather icon, temperature, or both, optionally colored to match the conditions.
- *Battery & AI usage*: charge status and usage rings for your AI subscriptions (needs the optional `codexbar-cli`). Bar also finds `codexbar` outside the session PATH, including Homebrew and `~/.local/bin`. The compact pill shows how soon the tightest window resets when quota is low.

= Panels

Point at a bar item (or click it, if you choose click-to-open in Layout settings) to open a detailed panel next to it:

- *System monitor*: CPU, GPU and memory use, and a network traffic graph with configurable refresh rate and history range.
- *Date & time*: a large clock, week numbers, monthly and weekly calendars, an optional read-only Google Calendar agenda with meeting links, and optional Google Tasks (*Working on*, *Today*, *Upcoming* and *Later* views where you can check off or undo tasks, or open Google Tasks in the browser for full edits). Tasks due after the upcoming range (3, 7 or 14 days) appear under *Later*.
- *Time*: countdowns and alarms (a duration or a clock time), a stopwatch with laps, and a timer pinned to the desktop.
- *Shelf*: staged files, text and pasted images, with a preview beside the list. Press #kbd("E") to edit the current text, or #kbd("L") to open a file's location. New downloads can be staged and then leave once they are used, or after a day. Code in a text file is highlighted with the shared code theme.
- *Weather*: hourly and 7-day forecasts with saved locations, wind, precipitation and weather-matched appearance. Colors follow the condition glyphs; cloudy and fog keep the app theme. The hourly chart draws precipitation behind the temperature line.
- *Media*: colors matched to the album art, a seek bar and a volume slider.
- *Battery & power*: charge level, power draw, battery health and cycle count, and power-profile switching. Power modes show icons; the performance label is *Perf*. Color follows charge, power saver, or low battery, using the same color roles as the weather card.
- *AI usage*: per-provider session and weekly limits, time until they reset, and daily usage charts.

= Quick Settings

Press #kbd("Super") + #kbd("A") (after you #link("/docs/bar/install#set-up-keyboard-bindings")[set up keyboard bindings]) to open the Quick Settings sidebar. It has network, Bluetooth, audio, night light, dark mode, Do Not Disturb, airplane mode, power saver, mic mute, power actions, a keep-awake toggle, shortcuts for screenshots, screen recording, the color picker, the #link("/docs/screen-capture/ruler")[screen ruler], text and QR capture, and #link("/docs/launcher")[Launcher] clipboard history, and an on-screen keyboard (which also includes *Characters* and *Clipboard* buttons from Launcher). The screen ruler tile needs Screen Capture 0.6.0 or newer. The icon on the brightness slider turns automatic brightness on or off. The icon stays inactive when Core has no usable light source.

#showcase("/showcase/bar/sidebar.svg", "Quick Settings sidebar with capture tiles including the screen ruler", caption: [Quick Settings. The screen ruler tile launches Screen Capture when it is installed.])

= Edit mode

Hold any pill for 250 ms, or press *Edit tiles* in Quick Settings, to edit the bar and Quick Settings together. Drag pills between groups, drag a whole group, choose which group stays centered, or hide a pill. The Quick Settings pill cannot be hidden. In the same mode, resize, rearrange, add or remove Quick Settings tiles. #kbd("Ctrl") + #kbd("Z") undoes and #kbd("Ctrl") + #kbd("Y") redoes while Quick Settings has focus. Tile edits stay a draft until *Done* or #kbd("Escape"). Closing the sidebar drops unsaved tile edits.

= Volume, brightness & notifications

- *Volume pop-up*: shows each change as you press the volume keys, or drag the slider directly with the mouse. You can boost volume up to 150%.
- *Brightness pop-up*: works with both real screen backlights and output-scoped software dimming, supports mouse dragging, and stays visible over fullscreen apps. Automatic brightness changes update the level without showing this pop-up.
- *Notifications*: your history is kept across restarts in grouped cards, alerts can appear on the left or right side of the screen, Do Not Disturb silences pop-ups, and Clear All can optionally remove critical notifications too.
