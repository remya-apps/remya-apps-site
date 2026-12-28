#import "/components.typ": *

#title[Befehlszeile]

Die ausführbare Datei heißt `remya_bar` und wird nach `~/.local/bin` installiert.

= Befehle und Flags

#table(
  columns: 2,
  table.header([Befehl], [Verhalten]),
  [`remya_bar`], [Startet Remy'a Bar auf allen angeschlossenen Monitoren oder aktiviert die bereits laufende Instanz.],
  [`remya_bar --settings [page]`], [Öffnet das eigenständige Einstellungsfenster und springt optional direkt zu einer der unten aufgeführten Seiten-IDs.],
  [`remya_bar timer`], [Listet Countdowns oder fügt einen mit einer Dauer (Timer) oder einer Uhrzeit (Wecker) hinzu. `pause`, `resume`, `cancel`, `snooze`, `pin` und `wait` steuern die laufende Leiste.],
  [`remya_bar stopwatch`], [Startet, schaltet um, speichert eine Runde oder setzt die Stoppuhr zurück. Ohne Verb wird ausgegeben, ob sie läuft.],
  [`remya_bar shelf`], [Listet abgelegte Dateien und Text. `add`, `copy`, `open`, `rm`, `clear`, `paste` und `show` verwalten die Ablage. `paste` legt Dateien, Text oder ein Zwischenablagebild ab.],
)

Timer-, Stoppuhr- und Ablage-Befehle sprechen mit der bereits laufenden Leiste. Sie starten sie nicht. Läuft Bar nicht, beenden sie sich mit "Remy'a Bar is not running".

= Seiten-IDs der Einstellungen

#table(
  columns: 2,
  table.header([Seiten-ID], [Seite]),
  [`layout`], [Layout],
  [`sidebar`], [Kacheln der Schnelleinstellungen und optionale eigene Befehle],
  [`osd`], [Bildschirmanzeige (inklusive minimalem `hyprsunset`-Gammawert)],
  [`weather`], [Wetter],
  [`calendar`], [Kalender],
  [`notifications`], [Benachrichtigungen],
  [`ai-ring`], [KI-Kontingentringe],
  [`tasks`], [Aufgaben],
  [`language`], [Gemeinsame Oberflächensprache],
  [`material-theme`], [Gemeinsames Material-Design (über Core synchronisiert)],
  [`account`], [Google-Konto und gemeinsames Profilbild],
  [`formats`], [Zeit- und Datumsformate, geteilt mit anderen Remy'a-Apps],
)

= D-Bus-Tastenkürzelsignale

Bar lauscht auf dem Sitzungsbus am Objektpfad `/top/remya/bar` auf Signale der Schnittstelle `top.remya.bar.Shortcuts`. Jedes Signal erwartet die Hyprland-Instanzsignatur (`$HYPRLAND_INSTANCE_SIGNATURE`) als Argument:

#table(
  columns: 2,
  table.header([Signal], [Wirkung]),
  [`ToggleSidebar`], [Seitenleiste für Schnelleinstellungen ein-/ausblenden],
  [`VolumeUp` / `VolumeDown`], [Lautstärke ändern und OSD anzeigen],
  [`VolumeMute`], [Stummschaltung umschalten und OSD anzeigen],
  [`BrightnessUp` / `BrightnessDown`], [Helligkeit ändern und OSD anzeigen],
)

Beispiel:

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

Einsatzbereite Hyprland-Tastenkombinationen findest du unter #link("/docs/bar/install")[Installation & Updates].
