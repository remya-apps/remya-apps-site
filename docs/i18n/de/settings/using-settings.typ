#import "/components.typ": *

#title[Settings verwenden]

= Zurechtfinden

- Drücke #kbd("Ctrl") + #kbd("K"), #kbd("Ctrl") + #kbd("F") oder #kbd("Ctrl") + #kbd("E"), um alle Einstellungen zu durchsuchen. Wähle ein Ergebnis mit den Pfeiltasten, öffne es mit #kbd("Enter") und verlasse die Suche mit #kbd("Esc").
- Drücke #kbd("Ctrl") + #kbd("Page Up") und #kbd("Ctrl") + #kbd("Page Down"), um zwischen Seiten der aktuellen Kategorie zu wechseln.
- Drücke #kbd("Alt") + #kbd("Left"), um zur vorherigen Seite zurückzukehren.
- Das Fenster öffnet sich mit 1280 × 720 und lässt sich bis auf 360 × 600 verkleinern, sofern deine Hyprland-Tiling-Regeln keine andere Größe vorgeben.

= Was verfügbar ist

Dieses Release listet 489 Steuerelemente auf 56 Seiten, und jedes davon ist als verfügbar markiert. Ein Steuerelement kann für die Hardware oder Dienste auf diesem Computer trotzdem deaktiviert sein. Vorschauseiten, die nur geplant waren, darunter Sperrbildschirm, Fingerabdruck und Remotedesktop, werden nicht mehr angezeigt.

#table(
  columns: 3,
  table.header([Kategorie], [Aktiv / gesamt], [Was du tun kannst]),
  [KI], [1 / 1], [Gemeinsame KI-Anbieter und CodexBar-Integration.],
  [System], [149 / 149], [Display-Anordnung, Helligkeit, Skalierung, Auflösung und Farbe, Nachtlicht, Speicherbereinigung, Gerätename und Systeminformationen.],
  [Ton], [17 / 17], [Ausgabe- und Eingabegeräte, Lautstärke, Stummschaltung, Routing pro App sowie Geräteprofile und Ports.],
  [Energie & Akku], [17 / 17], [Akkuverlauf, Leistungsaufnahme, Schwellenwerte für Energiesparen und Verhalten bei Inaktivität.],
  [Bluetooth & Geräte], [63 / 63], [Bluetooth-Geräte koppeln, Maus, Touchpad, Tastatur und Kürzel, Zuordnung eines Touchscreens zu einem Display und eine Kameravorschau.],
  [Netzwerk & Internet], [63 / 63], [Verbindungen, WLAN, VPN, Proxy-Einstellungen und Live-Datenverkehr.],
  [Erscheinungsbild], [100 / 100], [Gemeinsames Material-Design, Schriftarten und Code-Designs, Design-Sicherung, Hintergrundbilder, Symbol- und Mauszeigerdesigns, Fensterdarstellung, Animationen, Arbeitsbereiche und Systemglocke.],
  [Apps], [34 / 34], [Standard-Apps, installierte Anwendungen, AppImages (einschließlich welche Versionen akzeptiert werden), Autostart-Apps und Remy'a-Apps.],
  [Konten], [5 / 5], [Dein gemeinsames Remy'a-Profilbild und dein Name sowie eine Kiosk-Sitzung für eine einzelne Anwendung.],
  [Zeit & Sprache], [14 / 14], [Uhr, Zeitzone, automatische Uhrzeit, Sprache, Regionsformat sowie Zeit- und Datumsformate von Remy'a.],
  [Barrierefreiheit], [10 / 10], [Textgröße, Lupe, Orca-Einstellungen, Tastenwiederholung und Num Lock.],
  [Datenschutz & Sicherheit], [7 / 7], [Passkeys auf einem USB-Sicherheitsschlüssel und welche Ordner LocalSearch indiziert.],
  [System-Updates], [9 / 9], [Nach Arch-Paketupdates suchen und sie installieren (nur Arch Linux).],
)

= Remy'a-Apps

Die Seite *Remy'a-Apps* listet jede installierte Remy'a-App auf und öffnet ihr eigenes Einstellungsfenster. Bar, Launcher und Screen Capture verwalten ihre Einstellungen in ihren eigenen Fenstern statt innerhalb von Settings.

*Konten → Kiosk* benennt die Sitzung, wählt eine installierte grafische Anwendung und kann eine Vorschau starten. Die Vorschau benötigt das Paket `cage`. Eine Anmeldesitzung namens Remya Kiosk ist eine separate Administrator-Installation für ein dediziertes Konto, das dieses Profil bereits gespeichert hat.

*Datenschutz & Sicherheit → Passkeys* wählt einen USB-Sicherheitsschlüssel, listet seine Passkeys und löscht einen, nachdem du die Schlüssel-PIN eingibst. Die Dateiindizierung fügt LocalSearch-Ordner hinzu oder entfernt sie. Das Entfernen eines Ordners löscht seine Dateien nicht.

= Wenn System und gespeicherte Einstellungen voneinander abweichen

Stimmt der von dir gespeicherte Wert einer Einstellung nicht mit dem aktuell vom System verwendeten Wert überein und konnte Core den Systemwert nicht selbst übernehmen, zeigt Settings beide an. Wähle *System übernehmen*, um den aktuellen Systemwert zu behalten, oder *Gespeicherte anwenden*, um deinen gespeicherten Wert wiederherzustellen. Die beiden Aktionen stehen gemeinsam im Hinweis.
