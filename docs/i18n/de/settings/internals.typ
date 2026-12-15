#import "/components.typ": *

#title[Interna]

= Stack

Flutter 3.50.2, Rust 2024, PipeWire und GStreamer. Die UI-Komponenten stammen aus dem gemeinsamen Paket `remya_ui`.

= Verhältnis zu Core

Settings ist ein schließbarer Flutter-Prozess. #link("/docs/core")[Remy'a Core] (`remyad`) übernimmt Systemabgleich, Validierung, Rechteerweiterung und Speicherung, sodass beim Schließen von Settings der GUI-Speicher freigegeben wird, ohne einen Hintergrunddienst zu unterbrechen.

- *Core-gestützter Katalog*: Settings liest `Get("catalog")`, `Get("page:<id>")` und `Search` über die Sitzungs-D-Bus-Schnittstelle `top.remya.Core1`, statt eine eigene statische Kopie der Seiten auszuliefern.
- *Konfliktbehandlung*: Weicht die gespeicherte Konfiguration einer verwalteten Funktion vom Live-Systemzustand ab, zeigt Settings beide Werte an. *System übernehmen* und *Gespeicherte anwenden* lösen den Konflikt in die eine oder andere Richtung auf.
- *System-Updates*: Die Seite System-Updates nutzt den privilegierten Helfer `remya-core-update` von Core.

= Verzeichnis der Remy'a-Apps

Das Verzeichnis listet Apps auf, die als JSON-Dateien unter folgenden Pfaden registriert sind:

- `$XDG_DATA_HOME/remya/apps/*.json`
- `<XDG_DATA_DIRS>/remya/apps/*.json` — zum Beispiel `/usr/share/remya/apps/*.json` für Systempakete.

Bei Auswahl einer App wird `OpenApp` aufgerufen, wodurch das `--settings`-Fenster dieser App startet. Bar, Launcher und Screen Capture verwalten ihre App-Einstellungen selbst.

= Systemintegrationen

Implementierte Seiten steuern folgende Systemkomponenten an:

#table(
  columns: 2,
  table.header([Bereich], [Unterstützt durch]),
  [Nachtlicht], [`hyprsunset`],
  [Leerlauf-Richtlinie], [`hypridle`],
  [Hintergrundbilder], [`hyprpaper`],
  [Netzwerk], [NetworkManager],
  [Kameravorschau], [PipeWire, GStreamer 1.28+],
  [Verschlüsselungsstatus von Datenträgern], [UDisks2 (schreibgeschützt)],
  [Drucker], [CUPS],
  [Standard-Apps, Autostart], [MIME-Zuordnungen, XDG-Autostart-Einträge],
  [Passkeys], [libfido2 (USB FIDO2). Der Schlüssel benötigt Credential Management, eine PIN und Desktop-Zugriff auf sein hidraw-Gerät.],
  [Kiosk-Vorschau], [`cage`, in einer temporären Benutzersitzung.],
  [Dateiindizierung], [LocalSearch (Tracker-3-Miner-Einstellungen).],
  [Gemeinsame Schriftarten und Formate], [`remya/shared/typography.toml` und `formats.toml`.],
)

= Fenster

Der Desktop-Eintrag lautet `top.remya.settings` (`gtk-launch top.remya.settings`). Settings fordert ein Fenster mit 1280 × 720 logischen Pixeln und einem Minimum von 360 × 600 an, vorbehaltlich der Hyprland-Tiling-Regeln.
