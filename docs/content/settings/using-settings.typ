#import "/components.typ": *

#title[Using Settings]

= Finding your way

- Press #kbd("Ctrl") + #kbd("K"), #kbd("Ctrl") + #kbd("F") or #kbd("Ctrl") + #kbd("E") to search all settings. Use the arrow keys to choose a result, #kbd("Enter") to open it, and #kbd("Esc") to leave search.
- Press #kbd("Ctrl") + #kbd("Page Up") and #kbd("Ctrl") + #kbd("Page Down") to move between pages in the current category.
- Press #kbd("Alt") + #kbd("Left") to go back to the previous page.
- The window opens at 1280 × 720 and can shrink to 360 × 600, unless your Hyprland tiling rules size it differently.

= What's available

This release lists 489 controls on 56 pages, and every one of them is marked available. A control can still be disabled for the hardware or services on this computer. Preview pages that were only planned, including lock screen, fingerprint and remote desktop, are no longer shown.

#table(
  columns: 3,
  table.header([Category], [Working / total], [What you can do]),
  [AI], [1 / 1], [Shared AI providers and CodexBar integration.],
  [System], [149 / 149], [Display arrangement, brightness, scale, resolution and color, Night Light, storage cleanup, device name and system information.],
  [Sound], [17 / 17], [Output and input devices, volume, mute, per-app routing, and device profiles and ports.],
  [Power & battery], [17 / 17], [Battery history, power draw, Energy Saver thresholds, and what happens when you're idle.],
  [Bluetooth & devices], [63 / 63], [Pair Bluetooth devices, mouse, touchpad, keyboard and shortcuts, which display a touchscreen controls, and a camera preview.],
  [Network & internet], [63 / 63], [Connections, Wi-Fi, VPN, proxy settings, and live traffic.],
  [Appearance], [100 / 100], [Shared Material theme, fonts and code themes, theme backup, wallpapers, icon and cursor themes, window appearance, animations, workspaces, and the system bell.],
  [Apps], [34 / 34], [Default apps, installed applications, AppImages (including which versions to accept), startup apps, and Remy'a apps.],
  [Accounts], [5 / 5], [Your shared Remy'a profile picture and name, and a single-application kiosk session.],
  [Time & language], [14 / 14], [Clock, time zone, automatic time, language, region format, and Remy'a time and date formats.],
  [Accessibility], [10 / 10], [Text size, magnifier, Orca preferences, key repeat and Num Lock.],
  [Privacy & security], [7 / 7], [Passkeys on a USB security key, and which folders LocalSearch indexes.],
  [System updates], [9 / 9], [Check for Arch package updates and install them (Arch Linux only).],
)

= Remy'a apps

The *Remy'a apps* page lists every Remy'a app you have installed and opens its own settings window. Bar, Launcher and Screen Capture keep their preferences in their own windows rather than inside Settings.

*Accounts → Kiosk* names the session, picks one installed graphical application, and can start a preview. The preview needs the `cage` package. A sign-in session named Remya Kiosk is a separate administrator install, for a dedicated account that already saved this profile.

*Privacy & security → Passkeys* selects a USB security key, lists its passkeys, and deletes one after you enter the key PIN. File indexing adds or removes LocalSearch folders. Removing a folder does not delete its files.

= When the system and your saved settings disagree

If the value you saved for a setting doesn't match what the system is actually using, and Core could not adopt the system value on its own, Settings shows both. Choose *Adopt system* to keep the current system value, or *Apply saved* to restore your saved one. The two actions sit together in the notice.
