#import "/components.typ": *

#title[Bar verwenden]

Bar erscheint auf jedem angeschlossenen Monitor am oberen oder unteren Bildschirmrand. Sie passt sich automatisch an, wenn du einen Monitor anschließt, entfernst oder seine Skalierung änderst, und blendet sich hinter Vollbildfenstern aus.

= Elemente der Leiste

- *Arbeitsbereiche*: Zeigt aktive und belegte Arbeitsbereiche, die darauf geöffneten Apps, das fokussierte Fenster sowie Arbeitsbereiche, die Aufmerksamkeit erfordern. Scrolle zum Wechseln, nutze die Zurück-Schaltfläche zum Verlassen eines speziellen Arbeitsbereichs und klicke rechts für eine Übersicht. Zeige auf einen Arbeitsbereich, um seine Fenster in der Vorschau zu sehen, und ziehe ein Fenster auf einen anderen Arbeitsbereich.
- *Aktuelles Fenster & Medien*: Titel und App des fokussierten Fensters sowie Mediensteuerung für die laufende Wiedergabe. Lange Titel können durchlaufen.
- *Systemressourcen*: Live-Auslastung von CPU, Arbeitsspeicher, Netzwerk und GPU einschließlich NVIDIA-Karten.
- *Uhr & Benachrichtigungen*: Uhrzeit und Datum (Sekunden optional, gemäß den gemeinsamen Remy'a-Formaten) sowie die Anzahl ungelesener Benachrichtigungen.
- *Timer*: der nächste Countdown, Wecker oder die Stoppuhr.
- *Ablage*: Dateien, Text, Bilder und neue Downloads. Ziehe Einträge auf die Leiste oder füge sie im Panel mit #kbd("Ctrl") + #kbd("V") ein, einschließlich eines Zwischenablagebildes. Die Pill bleibt kompakt, wenn die Ablage leer ist.
- *Tray*: Symbole und Menüs von Apps, die im Hintergrund laufen. Menüs bleiben kompakt und scrollen, wenn sie lang sind. Selten benötigte Apps lassen sich einklappen.
- *Wetter*: aktuelles Wettersymbol, Temperatur oder beides – optional farblich passend zu den Bedingungen eingefärbt.
- *Akku & KI-Nutzung*: Ladestatus und Nutzungsringe für deine KI-Abonnements (benötigt das optionale `codexbar-cli`). Bar findet `codexbar` auch außerhalb des Sitzungs-PATH, einschließlich Homebrew und `~/.local/bin`. Die kompakte Pill zeigt, wie bald das engste Fenster zurückgesetzt wird, wenn das Kontingent niedrig ist.

= Panels

Zeige auf ein Element in der Leiste (oder klicke darauf, wenn in den Layout-Einstellungen Klick-zum-Öffnen gewählt ist), um ein Detailpanel daneben zu öffnen:

- *Systemmonitor*: CPU-, GPU- und Speichernutzung sowie ein Netzwerkverkehrsdiagramm mit konfigurierbarem Aktualisierungsintervall und Verlaufszeitraum.
- *Datum & Uhrzeit*: große Uhr, Kalenderwochen, Monats- und Wochenkalender, eine optionale schreibgeschützte Google-Kalender-Agenda mit Besprechungslinks sowie optionales Google Tasks (Ansichten *In Arbeit*, *Heute*, *Demnächst* und *Später*, in denen du Aufgaben abhaken, rückgängig machen oder für vollständige Bearbeitungen im Browser öffnen kannst). Aufgaben, die nach dem Zeitraum für „Demnächst“ (3, 7 oder 14 Tage) fällig sind, erscheinen unter *Später*.
- *Zeit*: Countdowns und Wecker (eine Dauer oder eine Uhrzeit), eine Stoppuhr mit Runden und ein auf dem Desktop angehefteter Timer.
- *Ablage*: abgelegte Dateien, Text und eingefügte Bilder, mit einer Vorschau neben der Liste. Drücke #kbd("E"), um den aktuellen Text zu bearbeiten, oder #kbd("L"), um den Speicherort einer Datei zu öffnen. Neue Downloads können abgelegt werden und verschwinden danach, sobald sie verwendet wurden oder nach einem Tag. Code in einer Textdatei wird mit dem gemeinsamen Code-Design hervorgehoben.
- *Wetter*: stündliche und 7-Tage-Vorhersagen mit gespeicherten Orten, Wind, Niederschlag und wetterabhängiger Darstellung. Farben folgen den Bedingungssymbolen; Bewölkt und Nebel behalten das App-Design. Das Stundendiagramm zeichnet den Niederschlag hinter die Temperaturlinie.
- *Medien*: Farben passend zum Albumcover, Suchleiste und Lautstärkeregler.
- *Akku & Energie*: Ladestand, Leistungsaufnahme, Akkuzustand und Ladezyklen sowie Wechsel des Energieprofils. Energiemodi zeigen Symbole; die Leistungsbezeichnung lautet *Perf*. Die Farbe folgt Ladestand, Energiesparmodus oder niedrigem Akku und nutzt dieselben Farbrollen wie die Wetterkarte.
- *KI-Nutzung*: Sitzungs- und Wochenlimits pro Anbieter, verbleibende Zeit bis zum Zurücksetzen und tägliche Nutzungsdiagramme.

= Schnelleinstellungen

Drücke #kbd("Super") + #kbd("A") (nachdem du die #link("/docs/bar/install#set-up-keyboard-bindings")[Tastenkombinationen eingerichtet] hast), um die Seitenleiste für Schnelleinstellungen zu öffnen. Sie bietet Netzwerk, Bluetooth, Audio, Nachtlicht, Dunkelmodus, Nicht stören, Flugmodus, Energiesparmodus, Mikrofonstummschaltung, Energieaktionen, einen Schalter zum Wachhalten, Verknüpfungen für Screenshots, Bildschirmaufnahmen, den Farbwähler, das #link("/docs/screen-capture/ruler")[Bildschirmlineal], Text- und QR-Aufnahme und den Zwischenablageverlauf von #link("/docs/launcher")[Launcher] sowie eine Bildschirmtastatur (die auch die Schaltflächen *Zeichen* und *Zwischenablage* von Launcher enthält). Die Kachel für das Bildschirmlineal benötigt Screen Capture 0.6.0 oder neuer. Das Symbol auf dem Helligkeitsregler schaltet die automatische Helligkeit ein oder aus. Das Symbol bleibt inaktiv, wenn Core keine nutzbare Lichtquelle hat.

#showcase("/showcase/bar/sidebar.svg", "Seitenleiste für Schnelleinstellungen mit Aufnahme-Kacheln einschließlich des Bildschirmlineals", caption: [Schnelleinstellungen. Die Kachel für das Bildschirmlineal startet Screen Capture, wenn es installiert ist.])

= Bearbeitungsmodus

Halte eine beliebige Pill 250 ms gedrückt oder drücke *Kacheln bearbeiten* in den Schnelleinstellungen, um die Leiste und die Schnelleinstellungen gemeinsam zu bearbeiten. Ziehe Pills zwischen Gruppen, ziehe eine ganze Gruppe, wähle, welche Gruppe zentriert bleibt, oder blende eine Pill aus. Die Schnelleinstellungen-Pill kann nicht ausgeblendet werden. Im selben Modus kannst du Schnelleinstellungen-Kacheln in der Größe ändern, neu anordnen, hinzufügen oder entfernen. #kbd("Ctrl") + #kbd("Z") macht rückgängig und #kbd("Ctrl") + #kbd("Y") stellt wieder her, solange die Schnelleinstellungen den Fokus haben. Kachelbearbeitungen bleiben ein Entwurf, bis *Fertig* oder #kbd("Escape"). Das Schließen der Seitenleiste verwirft ungespeicherte Kachelbearbeitungen.

= Lautstärke, Helligkeit & Benachrichtigungen

- *Lautstärke-Pop-up*: zeigt jede Änderung beim Drücken der Lautstärketasten, oder ziehe den Regler direkt mit der Maus. Du kannst die Lautstärke auf bis zu 150 % anheben.
- *Helligkeits-Pop-up*: funktioniert sowohl mit echter Bildschirmhintergrundbeleuchtung als auch mit bildschirmspezifischer Software-Abdunklung, unterstützt Ziehen mit der Maus und bleibt über Vollbild-Apps sichtbar. Automatische Helligkeitsänderungen aktualisieren den Wert, ohne dieses Pop-up zu zeigen.
- *Benachrichtigungen*: dein Verlauf bleibt über Neustarts hinweg in gruppierten Karten erhalten, Hinweise können links oder rechts auf dem Bildschirm erscheinen, Nicht stören schaltet Pop-ups stumm und „Alle löschen“ kann optional auch kritische Benachrichtigungen entfernen.
