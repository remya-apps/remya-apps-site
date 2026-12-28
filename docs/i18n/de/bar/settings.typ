#import "/components.typ": *

#title[Einstellungen]

Öffne das Einstellungsfenster von Bar über die Aktion *Settings* in deinem App-Launcher oder über die Seitenleiste der Schnelleinstellungen.

#table(
  columns: 2,
  table.header([Seite], [Was du ändern kannst]),
  [Layout], [Positionierung oben oder unten, Elemente zeilenweise mit Live-Vorschau anordnen oder dasselbe Layout auf der Leiste bearbeiten, indem du eine Pill hältst oder in den Schnelleinstellungen *Kacheln bearbeiten* drückst. Wähle außerdem, ob jede Karte bei Hover oder Klick öffnet, Anzahl der Arbeitsbereiche (1–10), anzuzeigende Systemwerte samt Aktualisierungsintervall und Diagrammverlauf, durchlaufende Medientitel, App-Namen auf Fenster-Pills, einzuklappende Tray-Apps, Sekunden in der Uhr und Touch-Vorschauen der Bildschirmtastatur.],
  [Seitenleiste], [Welche Schnelleinstellungen-Kacheln erscheinen und ein optionaler eigener Befehl für Screenshot, Aufnahme, Farbwähler, Bildschirmlineal, QR, Text, Zwischenablage und Zeichen. Ein leerer Befehl nutzt das installierte Screen Capture oder Launcher. Enthält diese Einstellungsdatei bereits eine `[actions]`-Tabelle von vor Bar 0.5.0, füge `ruler = ""` hinzu, damit die Lineal-Kachel diesen Standard behält.],
  [Bildschirmanzeige (OSD)], [Lautstärkeschritt, maximale Lautstärkeanhebung (100–150 %), Helligkeitsschritt und minimaler Software-Abdunklungs-Gammawert (10–90 %).],
  [Wetter], [Aktueller und gespeicherte Orte, Einheiten für Temperatur, Wind und Niederschlag, Pill-Stil (Symbol, Temperatur oder beides), wetterangepasstes oder App-Design, Standardvorhersage (stündlich oder 7 Tage) und Aktualisierungsintervall / Hintergrundaktualisierung.],
  [Kalender], [Optionale schreibgeschützte Google-Kalender-Verbindung, sichtbare Kalender, Standardansicht (Monat, Woche oder letzte merken), Wochenbeginn, Kalenderwochen, Sekunden in der Karten-Uhr, Agenda-Zeitraum (7, 14 oder 30 Tage), abgelehnte Termine und Einklappen beendeter Termine.],
  [Benachrichtigungen], [Nicht stören, Anzeigedauer der Pop-ups, Pop-up-Seite (links oder rechts), Benachrichtigungstöne, ob „Alle löschen“ auch kritische Benachrichtigungen entfernt, Ruhezeiten (ein Zeitfenster sowie während ein Fenster im Vollbild ist) und Prioritäts-Apps, die trotzdem durchkommen dürfen, z. B. Anrufe.],
  [KI-Kontingentringe], [Verfolgte KI-Anbieter anheften und sortieren (ist keiner angeheftet, zeigt die Leiste jeden verfolgten Anbieter, der Nutzung meldet), verbleibendes oder genutztes Kontingent wählen, Reihenfolge des äußeren Rings (`5h` oder `1w`) und die Warnschwelle für niedriges Kontingent.],
  [Zeit- und Datumsformate], [Uhrformat (12 Stunden, 24 Stunden oder benutzerdefiniert), kurzes Datum und der erste Wochentag. Dieselben Einstellungen gelten für jede Remy'a-App.],
  [Aufgaben], [Optionale Google-Tasks-Verbindung, sichtbare Aufgabenlisten, Zeitraum für „Demnächst“ (3, 7 oder 14 Tage), ob schreibgeschützte zugewiesene Aufgaben angezeigt werden und der lokale Bereich *In Arbeit* (bis zu 3 Aufgaben). Aufgaben, die nach dem Zeitraum für „Demnächst“ fällig sind, erscheinen unter *Später*.],
  [Sprache], [Die Oberflächensprache, geteilt mit jeder Remy'a-App. Bar folgt der gemeinsamen Sprache von Core (20 Sprachen).],
  [Material-Design], [Das Material-Design, geteilt mit allen Remy'a-Apps.],
  [Konto], [Optionales Google-Konto verbinden oder trennen, Google-Profilbild synchronisieren oder ein lokales Bild wählen — geteilt mit allen Remy'a-Apps.],
)

Änderungen an Design, Sprache und Profilbild wirken sich sofort auf alle Remy'a-Apps zugleich aus.
