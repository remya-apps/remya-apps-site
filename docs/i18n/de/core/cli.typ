#import "/components.typ": *

#title[CLI-Referenz]

Jede D-Bus-Methode auf `top.remya.Core1` besitzt einen passenden `remya`-Unterbefehl. Die Ausgabe erfolgt als UTF-8-JSON.

#table(
  columns: 2,
  table.header([Befehl], [Zweck]),
  [`remya get <key>`], [Liest `theme`, `catalog`, `page:<id>`, `system`, `display`, `display-brightness`, `auto-brightness`, `display-gamma`, `night-light`, `hostname`, `date-time`, `network`, `proxy`, `airplane`, `bluetooth`, `sound`, `power`, `battery-saver`, `battery-history:<json>`, `cameras`, `account-information`, `google-account`, `passkeys`, `kiosk`, `formats`, `interface`, `typography`, `code-theme`, `search-index`, `storage`, `printers`, `cleanup`, `startup`, `background`, `accent`, `fonts`, `system-information`, `updates`, `about` oder `<app-id>.<key>`.],
  [`remya get auto-brightness`], [Liest die Einstellungen der automatischen Helligkeit, die aktive Lichtquelle, den letzten Messwert und jedes Display.],
  [`remya set auto-brightness.enabled <true|false>`], [Schaltet die automatische Helligkeit ein oder aus. Sie startet aus.],
  [`remya set auto-brightness.source <sensor|daylight|camera>`], [Wählt die Lichtquelle. Eine Kamera wird nur genutzt, wenn sie ausgewählt ist.],
  [`remya set auto-brightness.interval <1-120>`], [Minuten zwischen Kameramessungen. Standard 5.],
  [`remya set auto-brightness.output:<output> <true|false>`], [Nimmt ein Display auf oder lässt es aus.],
  [`remya set auto-brightness.reset reset`], [Vergisst die gelernte Helligkeit und beginnt erneut beim aktuellen Wert.],
  [`remya get interface`], [Liest die gemeinsame Oberflächensprache. Standard `system`.],
  [`remya set interface.language <language>`], [Setzt die Sprache der Remy'a-Apps: `system` oder `en`, `zh-Hans`, `zh-Hant`, `ja`, `ko`, `de`, `fr`, `es`, `pt-BR`, `ru`, `it`, `pl`, `nl`, `tr`, `uk`, `cs`, `sv`, `id`, `vi` oder `th`. Ändert nicht die System-Locale. Fehlende Übersetzungen bleiben Englisch.],
  [`remya highlight`], [Hebt Text von der Standardeingabe mit dem gemeinsamen Code-Design hervor. `--path`, `--language`, `--dark` und `--ansi` wählen den Dateihinweis, die Syntax, das dunkle Design und die Terminalfarben.],
  [`remya set <id> <value|->`], [Validiert, speichert atomar und wendet eine System-, Shared- oder App-Einstellung an (`-` liest den Wert von stdin). Enthält `google-account.connect`, `google-account.avatar-sync`, `google-account.disconnect` und `google-account.cancel`.],
  [`remya google-calendar <json|->`], [Liest Google-Kalender und aufgelöste wiederkehrende Termine für das verbundene Konto (`-` liest JSON von stdin).],
  [`remya google-tasks <json|->`], [Führt eine kontogebundene Google-Tasks-Operation aus (`-` liest JSON von stdin).],
  [`remya passkey-list <device-id>` / `remya passkey-delete <device-id> <id>`], [Listet die discoverable Passkeys eines USB-Sicherheitsschlüssels oder löscht einen. Die PIN wird abgefragt und nicht gespeichert.],
  [`remya get backup.configuration-export` / `remya theme-backup-preview <json|->` / `remya set backup.configuration-restore <json|->`], [Exportiert, prüft und stellt das gemeinsame Material-Design wieder her.],
  [`remya replace <app>.<key> <json|-> <rev>`], [Revisionsgeprüfter Schreibvorgang für eine App-Einstellung (`-` liest JSON von stdin).],
  [`remya manage <feature>`], [Erfasst den aktuellen Live-Snapshot einer Systemfunktion und beginnt mit deren Verwaltung.],
  [`remya resolve <feature> <source>`], [Löst einen Konflikt mit `system` oder `settings` auf (oder `keep` / `revert` für ausstehende `display`-Modusänderungen).],
  [`remya install-appimage <path>`], [Installiert ein AppImage und zeigt den Fortschritt in Settings an.],
  [`remya list` / `remya search <query>`], [Listet Katalog-Steuerelemente auf oder durchsucht sie. Jedes Wort muss passen. Exakte Namen und IDs stehen zuerst, danach Präfixe, dann breitere Treffer.],
  [`remya open [page]` / `remya open-app <id> [page]`], [Öffnet Settings oder startet `[Desktop Action settings]` einer App mit `--settings [page]`.],
  [`remya watch [theme|all]`], [Streamt `Changed`-Signale als JSON-Zeilen.],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [Aktualisiert Live-Beobachtungen, startet das System neu, schließt die Settings-GUI oder beendet `remyad`.],
)

Was `manage` und `resolve` bedeuten, erfährst du unter #link("/docs/core/settings-model")[Einstellungsmodell].
