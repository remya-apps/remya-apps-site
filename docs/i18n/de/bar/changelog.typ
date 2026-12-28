#import "/components.typ": *

#title[Änderungsprotokoll]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- *Bearbeitungsmodus*: Halte eine beliebige Pill 250 ms gedrückt oder drücke *Kacheln bearbeiten* in den Schnelleinstellungen. Ziehe Pills zwischen Gruppen, ziehe eine ganze Gruppe, wähle, welche Gruppe zentriert bleibt, oder blende eine Pill aus. Die Schnelleinstellungen-Pill kann nicht ausgeblendet werden. Im selben Modus kannst du Schnelleinstellungen-Kacheln in der Größe ändern, neu anordnen, hinzufügen oder entfernen. #kbd("Ctrl") + #kbd("Z") macht rückgängig und #kbd("Ctrl") + #kbd("Y") stellt wieder her, solange die Schnelleinstellungen den Fokus haben. Kachelbearbeitungen bleiben ein Entwurf, bis *Fertig* oder #kbd("Escape"). Das Schließen der Seitenleiste verwirft ungespeicherte Kachelbearbeitungen.
- *Sprache*: Die Oberfläche folgt der gemeinsamen Sprache von Core (20 Sprachen). *Einstellungen → Sprache* (`remya_bar --settings language`) gilt für jede Remy'a-App.
- *Aufgaben*: *In Arbeit*, *Heute*, *Demnächst* und *Später*. Aufgaben, die nach dem Zeitraum für „Demnächst“ (3, 7 oder 14 Tage) fällig sind, erscheinen unter *Später*.
- *Akku*: Energiemodi zeigen Symbole. Die Leistungsbezeichnung lautet *Perf*. Die Farbe folgt Ladestand, Energiesparmodus oder niedrigem Akku und nutzt dieselben Farbrollen wie die Wetterkarte.
- *Tray*: Menüs bleiben kompakt und scrollen, wenn sie lang sind.
- *KI-Kontingent*: `codexbar` wird außerhalb des Sitzungs-PATH gefunden, einschließlich Homebrew und `~/.local/bin`.
- Erfordert Core `v0.7.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[Versionshinweise]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- *Ablage*: Füge ein Zwischenablagebild mit #kbd("Ctrl") + #kbd("V") ein. Bearbeite abgelegten Text in der Vorschau und öffne den Speicherort einer Datei. Zeilenschaltflächen warten nicht mehr auf einen Doppelklick.
- *Schnelleinstellungen*: Das Symbol auf dem Helligkeitsregler schaltet die automatische Helligkeit ein oder aus. Automatische Änderungen zeigen das Helligkeits-Pop-up nicht.
- *Wetter*: Wetterabhängige Farben folgen den Bedingungssymbolen. Bewölkt und Nebel behalten das App-Design.
- Erfordert Core `v0.6.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[Versionshinweise]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *Arbeitsbereiche*: Zeige auf einen Arbeitsbereich, um seine Fenster in der Vorschau zu sehen, und ziehe ein Fenster auf einen anderen Arbeitsbereich.
- *Ablage*: Eine leere Ablage bleibt kompakt. Liegen Einträge darin, sitzt eine Vorschau neben der Liste, einschließlich hervorgehobenem Code und Bildern.
- *Wetter*: Das Stundendiagramm zeichnet den Niederschlag hinter die Temperaturlinie.
- *Schnelleinstellungen*: Eine Kachel Bildschirmlineal öffnet das Lineal in #link("/docs/screen-capture")[Screen Capture] 0.6.0 oder neuer.
- *Upgrade*: Enthalten die Bar-Einstellungen bereits eine `[actions]`-Tabelle, füge `ruler = ""` hinzu, damit die Kachel Bildschirmlineal ihren Standardbefehl behält.
- Erfordert Core `v0.5.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[Versionshinweise]

= v0.4.1 #release-date("2026-12-05") #badge("beta", "Beta")

- Die Kacheln Bildschirmaufnahme und Farbwähler in den Schnelleinstellungen wurden mit Screen Capture v0.5.0 korrigiert.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[Versionshinweise]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- *Timer*: Countdowns, Wecker und eine Stoppuhr, mit einer Zeit-Pill und einem Panel sowie einem Timer, der auf dem Desktop angeheftet werden kann.
- *Ablage*: Dateien, Text und neue Downloads. Ziehe Einträge auf die Leiste, füge im Panel ein oder nutze `remya_bar shelf`.
- *Befehle*: `remya_bar timer`, `stopwatch` und `shelf` sprechen mit der bereits laufenden Leiste. Sie starten sie nicht.
- *Zeit und Datum*: Die Uhr verwendet die gemeinsamen Zeit- und Datumsformate von Remy'a.
- *KI-Kontingent*: Es gibt keine Begrenzung mehr auf drei angeheftete Anbieter. Ist keiner angeheftet, zeigt die Leiste jeden verfolgten Anbieter. Die kompakte Pill zeigt die Reset-Zeit des engsten Fensters, wenn das Kontingent niedrig ist.
- *Ressourcen*: Der GPU-Auslastungsverlauf bleibt gefüllt, während die Ressourcenkarte geschlossen ist. Sichtbare Widgets aktualisieren sich selbst, und Systemwerte werden nur gemessen, wenn etwas auf dem Bildschirm sie braucht.
- Erfordert Core `v0.4.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[Versionshinweise]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- *Wetter*: Wetter-Element in der Leiste und Vorhersage-Panel mit stündlicher und 7-Tage-Vorhersage, gespeicherten Orten, Einheiteneinstellungen und wetterangepassten Farben hinzugefügt.
- *Kalender & Aufgaben in der Uhr-Karte*: schreibgeschützte Google-Kalender-Integration (Monats-, Wochen- und Agenda-Ansicht mit Besprechungslinks) und Google-Tasks-Integration (Ansichten *In Arbeit*, *Heute* und *Demnächst* mit Abhaken und Rückgängig; vollständige Bearbeitung öffnet Google Tasks im Browser) hinzugefügt.
- *Google-Konto*: optionale Google-Konto-Anmeldung und Profilbild-Synchronisierung unter *Einstellungen → Konto* hinzugefügt.
- *Layout-Einstellungen*: Layout-Einstellungen mit zeilenweiser Pill-Anordnung, Live-Pill-Vorschauen, Hover- oder Klick-Auslösern pro Karte sowie konfigurierbarem Aktualisierungsintervall und Verlaufszeitraum für die Systemkarte neu gestaltet.
- *Benachrichtigungen*: gruppierten Benachrichtigungsverlauf und Desktop-Hinweise neu gestaltet, links- oder rechtsseitige Pop-up-Platzierung hinzugefügt und eine Option ergänzt, mit „Alle löschen“ auch kritische Benachrichtigungen zu entfernen.
- *OSD & Abdunklung*: Ziehen mit der Maus für die Regler der Lautstärke- und Helligkeits-Pop-ups hinzugefügt und Software-Abdunklung auf den jeweiligen Bildschirm begrenzt.
- *Schnelleinstellungen & Tastatur*: Dunkelmodus, Flugmodus, Energiesparmodus, Mikrofonstummschaltung und die Zwischenablage-Werkzeuge von #link("/docs/launcher")[Launcher] zu den Schnelleinstellungen sowie die Launcher-Schaltflächen *Zeichen* und *Zwischenablage* zur Bildschirmtastatur hinzugefügt.
- *Inkompatible Änderung*: Die Einstellung `remya-bar.tasks` wurde durch `remya-bar.tasks-clock` ersetzt, da Aufgaben in die Uhr-Karte gewandert sind.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[Versionshinweise]

= v0.2.1 #release-date("2026-11-18") #badge("beta", "Beta")

- Lautstärke-, Stummschaltungs- und Helligkeits-Pop-ups werden nun auch angezeigt, wenn eine App im Vollbild läuft.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[Versionshinweise]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Wahl, ob die Leiste oben oder unten sitzt (*Einstellungen → Layout*). Panels, Menüs, Tooltips und Pop-ups klappen passend um, und Layoutwechsel werden animiert.
- Gemeinsames Material-Design und Profilbild, angewendet noch bevor das Einstellungsfenster geöffnet wird.
- Leisten, Panels und Einstellungen laufen nun gemeinsam als eine App, und Systemwert-Diagramme behalten ihren Verlauf beim Neuaufbau der Leiste.
- Bessere Wiederherstellung beim erneuten Verbinden eines Displays.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[Versionshinweise]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Erste Beta, jetzt auf Remy'a Core `v0.1.0` aufgebaut, mit eigenständigem Einstellungsfenster und Pop-ups, die auch auf Systemereignisse reagieren.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[Versionshinweise]

= Entwicklungsvorschauen

- *`v0.1.0-dev.20261111.0` (2026-11-11)*: Benachrichtigungsverlauf über Neustarts hinweg gespeichert, Element und Panel für KI-Nutzung sowie Wiederherstellung nach Display-Trennung oder Ruhezustand. (#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[Versionshinweise])
- *`v0.1.0-dev.20261109.0` (2026-11-09)*: erste Vorschau mit einer Leiste auf jedem Monitor, Arbeitsbereichen, Medien, Tray, Uhr, Systemwerten, Akku, NVIDIA-GPU-Werten und Schnelleinstellungen. (#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[Versionshinweise])
