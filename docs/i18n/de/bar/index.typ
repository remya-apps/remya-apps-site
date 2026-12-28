#import "/components.typ": *

#title[Remy'a Bar]

Remy'a Bar ist eine flüssige Statusleiste für Hyprland. Sie sitzt oben oder unten auf jedem Monitor und bündelt deine Arbeitsbereiche, das aktuelle Fenster, Medien, Systemwerte, Wetter, Uhr, Benachrichtigungen und Tray-Symbole an einem Ort. Zeige auf ein Element oder klicke es an, um ein detailliertes Panel zu öffnen; öffne die Schnelleinstellungen für Netzwerk, Bluetooth, Ton und mehr.

#warning[
  Bar befindet sich in der *Beta*. Es setzt ein installiertes #link("/docs/core")[Remy'a Core] voraus, das leise im Hintergrund läuft und dein Design, Google-Konto und deine Einstellungen mit anderen Remy'a-Apps synchron hält.
]

#showcase("/showcase/bar/bar.svg", "Remy'a Bar über die Oberkante des Bildschirms", caption: [Eine Kapsel auf jedem Monitor, mit Arbeitsbereichen, der Uhr, dem Systemstatus und den Schnelleinstellungen.])

= Highlights

- *Arbeitsbereiche auf einen Blick*: Sieh, welche Arbeitsbereiche belegt sind, welche Apps darauf geöffnet sind und welche deine Aufmerksamkeit erfordern. Zeige auf einen Arbeitsbereich, um seine Fenster in der Vorschau zu sehen, und ziehe ein Fenster auf einen anderen Arbeitsbereich.
- *Mediensteuerung* für die aktuelle Wiedergabe, mit Farben passend zum Albumcover, Suchleiste und Lautstärkeregler.
- *Live-Systemwerte*: CPU-, Arbeitsspeicher-, Netzwerk- und GPU-Auslastung mit konfigurierbarem Aktualisierungsintervall und Verlaufsdiagrammen.
- *Wetter*: aktuelle Bedingungen direkt in der Leiste sowie ein Panel mit stündlicher oder 7-Tage-Vorhersage und gespeicherten Orten. Das Stundendiagramm zeichnet den Niederschlag hinter die Temperaturlinie.
- *Uhr, Kalender & Aufgaben*: Monats-, Wochen- und Agenda-Ansichten mit optionalen schreibgeschützten Google-Kalender-Terminen und Google-Tasks-Integration. Die Uhr folgt den gemeinsamen Zeit- und Datumsformaten von Remy'a.
- *Timer*: Countdowns, Wecker und eine Stoppuhr, mit dem nächsten Eintrag in der Leiste und einem Timer, den du auf dem Desktop anheften kannst.
- *Ablage*: Dateien, Text, Bilder und neue Downloads, abgelegt per Ziehen, Einfügen oder `remya_bar shelf add`. Einfügen nimmt auch ein Zwischenablagebild auf. Neben der Liste sitzt eine Vorschau, einschließlich hervorgehobenem Code und Bildern. Bearbeite abgelegten Text oder öffne den Speicherort einer Datei.
- *Seitenleiste für Schnelleinstellungen*: Netzwerk, Bluetooth, Audio, Nachtlicht, Dunkelmodus, Nicht stören, Flugmodus, Energiesparmodus, Mikrofonstummschaltung, Energieaktionen, Verknüpfungen für Screenshot, Aufnahme, ein Bildschirmlineal, automatische Helligkeit und die Launcher-Zwischenablage sowie eine Bildschirmtastatur.
- *Lautstärke- und Helligkeits-Pop-ups* mit ziehbaren Reglern, die auch über Vollbild-Apps sichtbar bleiben.
- *Benachrichtigungsverlauf*, der Neustarts überdauert, mit gruppierten Meldungen, links- oder rechtsseitiger Einblendung, Nicht stören und Ruhezeiten.
- *Positionierung oben oder unten*, Bearbeitung des Layouts auf der Leiste sowie ein gemeinsames Material-Design und eine gemeinsame Oberflächensprache über alle Remy'a-Apps hinweg. Halte eine Pill oder drücke *Kacheln bearbeiten* in den Schnelleinstellungen, um Pills und Kacheln neu anzuordnen.

#showcase-row(
  showcase("/showcase/bar/group-workspaces.svg", "Arbeitsbereich-Pills mit Fenstervorschauen", caption: [Arbeitsbereich-Pills zeigen die Fenster jedes Arbeitsbereichs in der Vorschau.]),
  showcase("/showcase/bar/card-weather.svg", "Wetterkarte mit einem stündlichen Temperatur- und Niederschlagsdiagramm", caption: [Die Wetterkarte stellt stündliche Temperatur und Niederschlag dar.]),
)

= Für wen es gedacht ist

Bar richtet sich an alle, die Hyprland nutzen und eine ausgereifte, sofort einsatzbereite Leiste möchten, statt sich eine aus Skripten zusammenzubauen. Du fügst deiner Hyprland-Konfiguration lediglich ein paar Tastenkombinationen hinzu; alles Weitere richtest du im eigenen Einstellungsfenster von Bar ein.

= Erste Schritte

+ #link("/docs/bar/install")[Installiere Bar] (und Core) und #link("/docs/bar/install#set-up-keyboard-bindings")[richte die Tastenkombinationen] für Schnelleinstellungen, Lautstärke und Helligkeit ein.
+ Lies #link("/docs/bar/using-bar")[Bar verwenden] für einen Rundgang und passe danach alles in den #link("/docs/bar/settings")[Einstellungen] an.
+ Der #link("/docs/bar/benchmark")[Benchmark] ist der Arbeitsspeicher und die CPU dieses Releases im Leerlauf.
