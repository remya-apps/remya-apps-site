#import "/components.typ": *

#title[Einstellungsmodell]

= Ebenen

Core teilt die Konfiguration in drei Ebenen auf, damit die Installation einer App niemals unbemerkt unabhängige Desktop-Einstellungen verändert:

#table(
  columns: 3,
  table.header([Ebene], [Zuständigkeit], [Speicherpfad]),
  [System], [Feature-Crates (`display`, `input`, `network`, `power`, `sound`, ...)], [`$XDG_CONFIG_HOME/remya/system/`],
  [Shared], [Material-Design (`theme.toml`), Zeit- und Datumsformate (`formats.toml`), Oberflächensprache (`interface.toml`), Schriftlisten (`typography.toml`), Code-Designs (`code-theme.toml`), Hintergrundbild-Akzent (`accent.toml`), KI-Endpunkte (`ai.toml`), optionaler Google-OAuth-Client (`google-oauth-client.json`)], [`$XDG_CONFIG_HOME/remya/shared/`],
  [App], [Einzelne App-Registrierungen in `remya/apps/<id>.json`], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

= Verwaltung bei Bedarf

Eine Systemfunktion wird erst dann *verwaltet*, wenn ihre gespeicherte Snapshot-Datei existiert: nach `remya manage <feature>`, nach dem Öffnen der zugehörigen Seite in Settings oder nach einem erfolgreichen `set` bzw. `resolve`. Bis dahin beobachtet `remyad` nur den Live-Zustand und schreibt beim Start niemals Hyprland- oder Systemdateien.

Ändert sich eine verwaltete Einstellung außerhalb von Remy'a und kann Core den neuen Wert überprüfen, aktualisiert es den gespeicherten Snapshot beim Aktualisieren. Diese Aktualisierung schreibt nicht ins System zurück. Ausstehende Bestätigungen und fehlgeschlagene Schreibvorgänge bleiben, wie sie sind. Weichen gespeicherter Wert und aktueller Desktop weiterhin voneinander ab, meldet Core einen Konflikt und wartet auf eine ausdrückliche Entscheidung: `resolve <feature> system` (Live-Systemwert übernehmen) oder `resolve <feature> settings` (gespeicherten Wert anwenden).

Werte, die sich naturgemäß laufend ändern, folgen immer dem Live-Zustand: Lautstärke, Stummschaltung, Standard-Audiogeräte, WLAN-Funkmodul, VPN-/Hotspot-Status, CUPS-Warteschlangen und Autostart-Einträge.

= Automatische Helligkeit

Die automatische Helligkeit ist eine Systemeinstellung, nutzt aber weder Manage noch Resolve. Sie startet aus und schreibt nichts, bis zum ersten erfolgreichen Set, das `auto-brightness.toml` anlegt. Gelernte Kurven liegen in dieser Datei. Das Öffnen von Display in Settings schaltet sie nicht ein.

= App-eigene Einstellungen

Apps registrieren strikte Draft-2020-12-JSON-Schemas unter `$XDG_DATA_HOME/remya/apps/<id>.json`. Eine geänderte Registrierung wird beim nächsten Aufruf gelesen, ein Upgrade benötigt also keinen Neustart von Core. Core:

- validiert Schreibvorgänge atomar und lehnt JSON-`null`-Werte ab;
- berechnet für jeden Wert eine SHA-256-Revision;
- unterstützt `Replace(id, json, revision)`, sodass konkurrierende Editoren Konflikte erkennen, statt ein anderes Fenster stillschweigend zu überschreiben.
