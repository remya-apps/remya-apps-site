#import "/components.typ": *

#title[Änderungsprotokoll]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Remy'a-Apps teilen sich eine Oberflächensprache. Der Standard folgt der Systemsprache. Die Wahl einer Sprache ändert nicht die System-Locale. Fehlende Übersetzungen bleiben Englisch.
- Tastenkürzel können beim Drücken einer Taste oder beim Loslassen ausgeführt werden. Links- oder Rechts-Super allein ist nur als Loslassen-Kürzel erlaubt. Bestehende Tastenkürzel ohne Loslassen-Markierung bleiben Drücken-Kürzel.
- Kameramessungen für die automatische Helligkeit können alle ganzen Minuten von 1 bis 120 laufen. Der Standard ist 5. Die bisherigen Optionen 1, 5, 15 und 30 funktionieren weiterhin.
- Ein dunkler Raum wird sofort abgedunkelt: Die erste Kameramessung unter 1 Lux nutzt die Standardkurve, statt die aktuelle Helligkeit zu behalten.
- Eine verdeckte Kamera stoppt geplante Messungen und lässt die Helligkeit unverändert. Die Messungen werden fortgesetzt, wenn die Pause endet (Bildschirme an, Deckel offen oder Aufwachen) oder wenn die automatische Helligkeit wieder eingeschaltet wird. Ein bereits geschlossener Datenschutzschalter wird nicht gestartet.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[Versionshinweise]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- Die automatische Helligkeit kann dem Licht auf jedem unterstützten Display folgen. Sie ist aus, bis du sie einschaltest. Core nutzt einen Umgebungslichtsensor oder eine Tageslichtschätzung und eine Kamera nur, wenn du eine auswählst.
- Eine manuelle Helligkeitsänderung bleibt, bis sich das Licht ändert. Du kannst die gelernte Helligkeit zurücksetzen und ein Display auslassen.
- Das Ändern des gemeinsamen Designs oder der Darstellung bleibt seltener nach einer anderen Aktualisierung blockiert.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[Versionshinweise]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- Ändert sich eine verwaltete Systemeinstellung außerhalb von Remy'a, aktualisiert Core beim Aktualisieren seinen gespeicherten Snapshot, sofern es den neuen Wert überprüfen kann. Diese Aktualisierung schreibt nicht auf den Desktop zurück. Ausstehende Bestätigungen und fehlgeschlagene Schreibvorgänge bleiben unverändert.
- Gemeinsame Code-Designs für die Syntaxhervorhebung, gemeinsame Material-Dateisymbole und Bildvorschauen, die SVG und weitere Rasterformate einschließen.
- Eine geänderte App-Registrierung wird beim nächsten Aufruf übernommen. Core muss dafür nicht neu gestartet werden.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[Versionshinweise]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Gemeinsame Zeit- und Datumsformate sowie Schriftlisten für Remy'a-Apps: 12- oder 24-Stunden-Zeit, kurzes Datum, erster Wochentag sowie Anzeige-, Monospace- und Emoji-Schriftarten.
- Die Einstellungssuche reiht exakte Namen und IDs zuerst, dann Präfixe, dann breitere Treffer.
- Tastaturwiederholung, Num Lock, layoutbewusste Kürzel sowie Profile und Ports von Audiogeräten.
- USB-Sicherheitsschlüssel: discoverable Passkeys auflisten und löschen. Kiosk-Sitzungen für eine einzelne Anwendung, mit verschachtelter Vorschau und optionaler Anmeldesitzung.
- Export und Wiederherstellung des gemeinsamen Material-Designs sowie gemeinsame Datei- und Textvorschauen für Remy'a-Apps.
- Der Hintergrunddienst verbraucht nach einem Neuladen weniger Speicher.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[Versionshinweise]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Gemeinsamer Google-Konto-Dienst: PKCE-S256- + OpenID-Connect-Desktop-OAuth-Flow mit Token-Speicherung im Secret-Service-Schlüsselbund (`libsecret`), optionaler Profilbild-Synchronisierung, schreibgeschützten Google-Kalender-Snapshots sowie Google Tasks mit Lese-/Schreibzugriff.
- Bildschirmspezifische Display-Abdunklung über `hyprsunset` sowie eine optionale Umgebungsvariable `REMYA_BACKLIGHT_RAW_ONE` für Panels, die für Rohhelligkeit `1` verifiziert sind.
- Vereinheitlichte MD3E-Auswahlsteuerelemente (`SettingsSegmentedButton` und `SettingChoice`) in `remya_ui`.
- NixOS-Entwicklungsshells (`shell.nix`, `nix/flutter-shell.nix`) und Debugging-Anleitung.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[Versionshinweise]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Gemeinsames Material-Design und Profilbild, bearbeitbar aus jeder Remy'a-App heraus.
- Auswahl, zu welchem Display ein Touchscreen gehört.
- Zeigt an, ob ein Datenträger verschlüsselt ist (schreibgeschützt).
- Zuverlässiger: Zeitlimits beim Warten auf Zugangsdaten und automatische Wiederverbindung von Apps für Live-Updates.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[Versionshinweise]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Erste eigenständige Beta, aus Settings ausgegliedert: der Hintergrunddienst, das Befehlszeilenwerkzeug `remya`, Speicherung von App-Einstellungen, sorgfältige Verwaltung von Systemeinstellungen und der optionale System-Updater.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[Versionshinweise]
