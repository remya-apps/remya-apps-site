#import "/components.typ": *

#title[Remy'a Bar]

Remy'a Bar is a fluid status bar for Hyprland. It sits at the top or bottom of every monitor and puts your workspaces, the current window, media, system stats, weather, the clock, notifications and tray icons in one place. Point at or click an item to get a detailed panel; open Quick Settings for network, Bluetooth, sound and more.

#warning[
  Bar is in *Beta*. It needs #link("/docs/core")[Remy'a Core] installed, which runs quietly in the background and keeps your theme, Google account and settings in sync with other Remy'a apps.
]

#showcase("/showcase/bar/bar.svg", "Remy'a Bar across the top of the screen", caption: [One capsule on each monitor, with workspaces, the clock, system status and Quick Settings.])

= Highlights

- *Workspaces at a glance*: see which workspaces are in use, which apps are open on them, and which need your attention. Point at a workspace to preview its windows, and drag a window onto another workspace.
- *Media controls* for whatever is playing, with album-art colors, a seek bar and a volume slider.
- *Live system stats*: CPU, memory, network and GPU usage, with configurable refresh rate and history graphs.
- *Weather*: current conditions in the bar and an hourly or 7-day forecast panel with saved locations. The hourly chart draws precipitation behind the temperature line.
- *Clock, Calendar & Tasks*: month, week and agenda views with optional read-only Google Calendar events and Google Tasks integration. The clock follows the shared Remy'a time and date formats.
- *Timers*: countdowns, alarms and a stopwatch, with the next one on the bar and a timer you can pin to the desktop.
- *Shelf*: files, text, images and new downloads, staged by drag, paste or `remya_bar shelf add`. Paste also takes a clipboard image. A preview sits beside the list, including highlighted code and images. Edit staged text, or open a file's location.
- *Quick Settings sidebar*: network, Bluetooth, audio, night light, dark mode, Do Not Disturb, airplane mode, power saver, mic mute, power actions, screenshot, recording, a screen ruler, automatic brightness, and Launcher clipboard shortcuts, and an on-screen keyboard.
- *Volume and brightness pop-ups* with draggable sliders that stay visible even over fullscreen apps.
- *Notification history* that survives restarts, with grouped alerts, left or right popup placement, Do Not Disturb and quiet hours.
- *Top or bottom placement*, on-bar layout editing, and a shared Material theme and interface language across all Remy'a apps. Hold a pill or press *Edit tiles* in Quick Settings to rearrange pills and tiles.

#showcase-row(
  showcase("/showcase/bar/group-workspaces.svg", "Workspace pills showing window previews", caption: [Workspace pills preview the windows on each workspace.]),
  showcase("/showcase/bar/card-weather.svg", "Weather card with an hourly temperature and precipitation chart", caption: [The weather card charts hourly temperature and precipitation.]),
)

= Who it's for

Bar is made for people running Hyprland who want a polished, ready-to-use bar instead of assembling one from scripts. You add a few keybindings to your Hyprland config; everything else is configured in Bar's own settings window.

= Get started

+ #link("/docs/bar/install")[Install Bar] (and Core), and #link("/docs/bar/install#set-up-keyboard-bindings")[set up keyboard bindings] for Quick Settings, volume and brightness.
+ Read #link("/docs/bar/using-bar")[Using Bar] for a tour, then adjust it in #link("/docs/bar/settings")[Settings].
+ The #link("/docs/bar/benchmark")[benchmark] is the idle memory and CPU of this release.
