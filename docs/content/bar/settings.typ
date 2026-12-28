#import "/components.typ": *

#title[Settings]

Open Bar's settings window from the *Settings* action in your app launcher or from the Quick Settings sidebar.

#table(
  columns: 2,
  table.header([Page], [What you can change]),
  [Layout], [Top or bottom placement, arrange items row by row with live previews, or edit the same layout on the bar by holding a pill or pressing *Edit tiles* in Quick Settings. Also choose whether each card opens on hover or click, number of workspaces (1–10), which system stats to show plus refresh rate and graph history range, scrolling media titles, app names on window pills, tray apps to fold away, clock seconds, and on-screen keyboard touch previews.],
  [Sidebar], [Which Quick Settings tiles appear, and an optional custom command for screenshot, recording, color picker, screen ruler, QR, text, clipboard and characters. An empty command uses the installed Screen Capture or Launcher. If this settings file already has an `[actions]` table from before Bar 0.5.0, add `ruler = ""` so the ruler tile keeps that default.],
  [On-screen display], [Volume step, maximum volume boost (100–150%), brightness step, and minimum software dimming gamma (10–90%).],
  [Weather], [Current and saved locations, temperature, wind and precipitation units, pill style (icon, temperature, or both), weather-matched or app theme appearance, default forecast (hourly or 7-day), and refresh interval / background refresh.],
  [Calendar], [Optional read-only Google Calendar connection, visible calendars, default view (month, week, or remember last), week start day, week numbers, seconds in the card clock, agenda range (7, 14, or 30 days), declined events, and folding finished events.],
  [Notifications], [Do Not Disturb, how long pop-ups stay, popup side (left or right), notification sounds, whether Clear All removes critical notifications, quiet hours (a time window, and while a window is fullscreen), and priority apps that can still get through, such as calls.],
  [AI quota rings], [Pin and order tracked AI providers (with none pinned, the bar shows every tracked provider that reports usage), choose remaining or used quota, outer ring order (`5h` or `1w`), and the low-quota warning threshold.],
  [Time and date formats], [Clock format (12-hour, 24-hour or custom), short date, and the first day of the week. The same choices apply to every Remy'a app.],
  [Tasks], [Optional Google Tasks connection, visible task lists, upcoming range (3, 7, or 14 days), whether to show read-only assigned tasks, and the local *Working on* section (up to 3 tasks). Tasks due after the upcoming range appear under *Later*.],
  [Language], [The interface language, shared with every Remy'a app. Bar follows Core's shared language (20 languages).],
  [Material theme], [The Material theme, shared with all Remy'a apps.],
  [Account], [Connect or disconnect an optional Google account, sync your Google profile picture or choose a local picture, shared with all Remy'a apps.],
)

Theme, language and profile picture changes apply to every Remy'a app at once.
