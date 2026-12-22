#import "/components.typ": *

#title[Speicherorte]

Remy'a folgt der XDG-Basisverzeichnis-Struktur. Es werden nur absolute XDG-Variablen berücksichtigt; ein relativer Wert fällt auf den Standardpfad unter `$HOME` zurück.

#table(
  columns: 2,
  table.header([Zweck], [Standardpfad]),
  [Systemeinstellungen], [`~/.config/remya/system/` (enthält `auto-brightness.toml`, nachdem die automatische Helligkeit erstmals gespeichert wurde)],
  [Gemeinsames Design, Zeit- und Datumsformate, Schriftarten, Akzentfarbe, Google-Konto und KI-Konfiguration], [`~/.config/remya/shared/`],
  [App-Einstellungen (verwaltet von Core)], [`~/.config/remya/<app>/settings.toml`],
  [Registrierungen für App-Einstellungen], [`~/.local/share/remya/apps/<id>.json`],
  [Daemon-Zustand und SQLite-Datenbanken], [`~/.local/state/remya/` (Core kann kurz `auto-brightness-camera.json` behalten, während eine Kameramessung die Kamera wiederherstellt)],
  [Zwischenspeicher (Profilbilder, Vorschauen, Kalender)], [`~/.cache/remya/`],
)

= Residente Dienste

Diese laufen in der `systemd`-Benutzersitzung, gebunden an `graphical-session.target`:

- `top.remya.core.service` — der Core-Daemon, der auch den Sitzungs-D-Bus-Dienst `top.remya.Core1` bereitstellt.
- `top.remya.bar.service` — Remy'a Bar.
- `top.remya.launcher.apps.service`, `top.remya.launcher.clipboard.service` und `top.remya.launcher.gui.service` — der App-Index von Launcher, der Wayland-Zwischenablageverlauf sowie der optionale residente GUI-Dienst.

Installiere oder aktualisiere Core vor jeder anderen App, damit gemeinsame Schemas und die Schnittstelle `top.remya.Core1` kompatibel bleiben. Das vollständige Einstellungsmodell und die API findest du unter #link("/docs/core")[Core].
