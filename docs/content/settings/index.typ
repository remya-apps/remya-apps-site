#import "/components.typ": *

#title[Remy'a Settings]

Remy'a Settings is a Material Design 3 Expressive settings app for your Hyprland desktop. It brings displays, sound, power, devices, network, appearance and more into one window, and gives you a single place to open the settings of every installed Remy'a app.

#warning[
  Settings is an *early development preview* (`Dev`). The pages in this release are implemented. A control stays disabled when this hardware, service or permission cannot use it.
]

= What you can do

- Change system settings across 13 categories: displays and Night Light, sound devices and per-app volume, battery and power saving, Bluetooth and input devices, Wi-Fi and VPN, wallpapers, themes and fonts, default apps, time and language, and system updates.
- On Accounts, set a kiosk session that runs one application. On Privacy & security, manage passkeys on a USB security key and choose which folders are indexed.
- On Colors and themes, choose display, monospace and emoji fonts used by Remy'a apps, and the light and dark code themes they use for syntax highlighting. On Language and Region, choose their time format, short date and first day of the week.
- Search every setting from one search box.
- Pick a shared Material theme and profile picture that other Remy'a apps use too.
- Open the dedicated settings window of each installed Remy'a app from one list.

Settings is a lightweight window: closing it never stops anything running in the background. Your changes are kept by #link("/docs/core")[Remy'a Core], the shared background service installed alongside every Remy'a app.

= Learn more

- #link("/docs/settings/install")[Install & update]
- #link("/docs/settings/using-settings")[Using Settings] — every category and what's available today
- #link("/docs/settings/changelog")[Changelog]
- #link("/docs/settings/whats-next")[What's next]
- #link("/docs/settings/development")[Development], for the repository layout and the checks to run
