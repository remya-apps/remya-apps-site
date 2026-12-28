#import "/components.typ": *

#title[D-Bus & Dateien]

= D-Bus

- *Schnittstelle*: `top.remya.Core1` auf dem Sitzungsbus, Objektpfad `/top/remya/Core1`.
- *Aktivierung*: `$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` startet `remyad` bei Bedarf.
- *systemd*: `$XDG_DATA_HOME/systemd/user/top.remya.core.service` ist unter `graphical-session.target` aktiviert.
- *Google-APIs*: `GoogleCalendar(request)` und `GoogleTasks(request)` führen begrenzte HTTPS-Anfragen für das verbundene Konto aus; OAuth-Tokens, Kalendertermine und Aufgabeninhalte werden niemals über `Changed` gesendet.
- *Automatische Helligkeit*: `Get("auto-brightness")` und `Set` auf `auto-brightness.enabled`, `.source`, `.interval`, `.output:<output>` und `.reset`. `.interval` ist eine ganze Minutenzahl von 1 bis 120. `Changed("auto-brightness", state)` veröffentlicht Aktualisierungen. Hardware-Helligkeitsbeobachtungen enthalten `automatic`, wenn der letzte Schreibvorgang automatisch war.
- *Oberflächensprache*: `Get("interface")` und `Set("interface.language")`. `Changed("interface")` veröffentlicht Aktualisierungen. Der Standard ist `system`.

= Installierte Dateien

- `remyad`, `remya-core-update` und `remya` werden nach `$XDG_DATA_HOME/remya/remya_core/` installiert, mit einem Symlink unter `~/.local/bin/remya`.
- Konfiguration liegt unter `$XDG_CONFIG_HOME/remya/` (siehe #link("/docs/core/settings-model")[Einstellungsmodell]); App-Schemas unter `$XDG_DATA_HOME/remya/apps/`.
- Optionale Google-Desktop-OAuth-Client-Zugangsdaten liegen unter `$XDG_CONFIG_HOME/remya/shared/google-oauth-client.json` (Modus `0600`). Refresh-Tokens und gewährte Metadaten werden im Secret-Service-Schlüsselbund des Benutzers (`libsecret`) gespeichert.
- Zwischenspeicher, Daten und Zustand liegen unter `$XDG_CACHE_HOME/remya/core/` (einschließlich `google-avatar-*.png` und `google-calendar/`), `$XDG_DATA_HOME/remya/core/` (einschließlich heruntergeladener Code-Designs in `code-themes/`) und `$XDG_STATE_HOME/remya/core/`.
- Die gemeinsame Oberflächensprache wird nach dem ersten Schreibvorgang unter `$XDG_CONFIG_HOME/remya/shared/interface.toml` gespeichert.
- Die automatische Helligkeit speichert `auto-brightness.toml` unter `$XDG_CONFIG_HOME/remya/system/`. Eine Kameramessung kann kurz `auto-brightness-camera.json` unter `$XDG_STATE_HOME/remya/core/` schreiben und entfernt die Datei, nachdem die Kamera wiederhergestellt wurde.

= Hyprland-Dateien

Core schreibt ausschließlich die folgenden dokumentierten Dateien unter `$XDG_CONFIG_HOME/hypr/` und verweigert Änderungen an Dateien, bei denen das strikte Parsing fehlschlägt:

- `remya-settings/*.lua`
- `monitors.lua`
- `hyprsunset.conf`
- `hypridle.conf`
- `hyprpaper.conf`

= Opt-in für Backlight-Controller

Für interne Panels, die verifiziert auch bei Rohhelligkeit `1` sichtbar bleiben, setze `REMYA_BACKLIGHT_RAW_ONE` in der Umgebung von `top.remya.core.service` auf den kanonischen sysfs-Controller-Pfad (`readlink -f /sys/class/backlight/<controller>`). Andere Controller verwenden eine konservative Untergrenze von 1 % Rohhelligkeit.

= System-Updater

- *Paketierte Installationen*: `/usr/lib/remya-core/remya-core-update`.
- *Quellcode-Installationen* (`sudo python tool/install_system_updater.py`): `/usr/local/libexec/remya-core-update`, mit einer benutzerspezifischen Polkit-Regel.

#note[
  Core führt keine automatische Migration vom alten Komplettpaket von Settings vor der Aufteilung durch. Die genauen Dateipfade findest du unter #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration].
]
