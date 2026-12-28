#import "/components.typ": *

#title[Remy'a Core]

Remy'a Core is the background service that every Remy'a app needs. Install it once and forget about it: there is no window to open. It starts with your session and keeps your theme, profile picture and settings in sync across #link("/docs/bar")[Bar], #link("/docs/screen-capture")[Screen Capture], #link("/docs/launcher")[Launcher] and #link("/docs/settings")[Settings].

#warning[
  Core is in *Beta*. Always install or update Core before any other Remy'a app.
]

= Why it's needed

Each Remy'a app talks to Core instead of to the other apps. That means you can install only the apps you want: Bar works without Settings, Screen Capture works without Bar, and so on, while they all share one theme and one set of preferences.

= What it does for you

- *One theme everywhere*: change the Material theme or your profile picture in one app and every Remy'a app follows.
- *Shared fonts, time formats, language and code themes*: display, monospace and emoji fonts, 12-hour or 24-hour time, a short date, the first day of the week, the interface language, and the light and dark syntax-highlighting themes apply to every Remy'a app and leave other programs unchanged.
- *Shared file icons and previews*: apps can show the same Material file icons, and the same previews for text, SVG and raster images.
- *Automatic brightness (optional)*: follow the light on each supported display. It stays off until you turn it on. Core uses a light sensor or a daylight estimate, and uses a camera only if you select one. Camera readings can run every 1 to 120 minutes. A covered camera pauses scheduled readings. See #link("/docs/core/automatic-brightness")[Automatic brightness].
- *Shared Google account (optional)*: connect once and share your sign-in, profile picture sync, read-only Calendar snapshots, and Tasks across Remy'a apps, with tokens stored in your system keyring.
- *Leaves your desktop alone*: Core doesn't touch a desktop setting until you work with it in a Remy'a app, for example by opening its page in Settings. If that setting later changes outside Remy'a and Core can verify the new value, it updates its saved copy and does not write the change back. If it cannot verify the value, it asks you which one to keep.
- *Safe system updates (optional)*: an optional updater lets Remy'a apps run a full system update after asking for your password. It can only run that one update, nothing else.

= Next steps

#link("/docs/core/install")[Install Core], then install the apps you want from the #link("/docs/start")[start page]. Optional automatic brightness is described on #link("/docs/core/automatic-brightness")[Automatic brightness]. Building the daemon, and the reload-memory check, are on #link("/docs/core/development")[Development] and #link("/docs/core/benchmark")[Benchmark].
