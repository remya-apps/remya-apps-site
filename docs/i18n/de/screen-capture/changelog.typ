#import "/components.typ": *

#title[Änderungsprotokoll]

= v0.8.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Die Oberfläche folgt der gemeinsamen Sprache von Remy'a. Wähle aus 20 Sprachen oder behalte die Systemsprache. Die Einstellungsseite Sprache wendet die Wahl auf jede Remy'a-App an.
- Aufnahme, Bildschirmaufnahme, Bearbeitung, OCR, das Lineal, die Befehlszeile und gespeicherte Einstellungen verhalten sich wie in `v0.7.1`.
- Erfordert Remy'a Core `v0.7.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[Versionshinweise auf GitHub]

= v0.7.1 #release-date("2026-12-26") #badge("beta", "Beta")

- Aufnahme-Overlays auf mehreren Displays öffnen sich deutlich schneller.
- Der Schnellstart ignoriert Display-Layoutänderungen im Leerlauf, sodass die nächste Aufnahme trotzdem startet.
- Erfordert Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[Versionshinweise auf GitHub]

= v0.7.0 #release-date("2026-12-22") #badge("beta", "Beta")

- Scroll-Aufnahmen können von Hand scrollen. Drücke #kbd("M") oder wähle *Von Hand scrollen*, scrolle die Seite und wähle dann *Fertig*.
- Automatisches Scrollen hält den Zeiger aus der Aufnahme, pausiert, während du den Zeiger nutzt, und lässt dich klicken, wo das Rad drehen soll.
- Das Bereichs-Overlay öffnet sich schneller. Der Schnellstart hält im Leerlauf weniger Arbeitsspeicher.
- Erfordert Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[Versionshinweise auf GitHub]

= v0.6.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *Bildschirmlineal*: `remya_screen_capture ruler` misst Entfernungen und Flächen. Es rastet an nahen Kanten ein, und auf einem skalierten Display kann es logische oder physische Pixel ausgeben.
- Wähle das Mikrofon in der Einrichtungsleiste der Aufnahme, bevor eine Aufnahme startet.
- Screenshot-Dateinamen folgen einem Muster. Standard ist `Screenshot_{date}_{time}`.
- Der Markierungseditor ergänzt Spotlights und abgerundete Rechtecke.
- Ist eine gespeicherte Einstellung ungültig, meldet Screen Capture das, bevor die Aufnahme startet.
- Erfordert Remy'a Core `v0.5.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[Versionshinweise auf GitHub]

= v0.5.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Text- und QR-Aufnahmemodi kopieren erkannten Text oder dekodierte QR-Codes aus einem Bereich oder einem Fenster. Die Texterkennung läuft offline (PP-OCRv6), mit den Modellen Fast, Balanced und Accurate.
- `remya_screen_capture screen` nimmt den Bildschirm unter dem Zeiger auf und zeigt die Ergebnisleiste, ohne das Auswahl-Overlay.
- Der Markierungseditor nimmt Farben aus dem Screenshot und zeigt jede Schrift in ihrer eigenen Schriftart in der Vorschau.
- *Inkompatible Änderung:* Aufnahmeaktionen sind Unterbefehle. `remya_screen_capture --record` ist jetzt `remya_screen_capture record`, und `remya_screen_capture --color-picker` ist jetzt `remya_screen_capture color`. Aktualisiere Skripte und Hyprland-Tastenkombinationen. `--settings [page]` und `--background` bleiben unverändert. Neue Befehle: `window`, `text`, `qr` und `screen` (`region` bleibt der Standard).
- Das Verwerfen einer Aufnahme gibt ihre Overlay-Flächen frei.
- Erfordert Remy'a Core `v0.4.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[Versionshinweise auf GitHub]

= v0.4.2 #release-date("2026-11-28") #badge("beta", "Beta")

- Eine Änderung des Display-Layouts bricht einen laufenden Screenshot ab und gibt die Aufnahmesperre frei.
- Das Schließen einer Auswahl gibt die Sperre vor der Zwischenablagearbeit frei, sodass der nächste Screenshot nicht blockiert wird.
- Native Fensteränderungen warten, bis GTK fertig gezeichnet hat.
- Nach einem fehlgeschlagenen Start des Aufnahme-Backends kann das Screenshot-Kürzel es erneut versuchen.
- Erfordert Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[Versionshinweise auf GitHub]

= v0.4.1 #release-date("2026-11-27") #badge("beta", "Beta")

- Im residenten Modus konnte das Screenshot-Kürzel die Auswahl und Aktionsschaltflächen des vorherigen Screenshots zeigen.
- Erfordert Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[Versionshinweise auf GitHub]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Optionaler Schnellstart (`resident-startup`, standardmäßig aktiviert) über `top.remya.screen_capture.gui.service` (`--background`), sodass Aufnahme-Overlays sofort erscheinen.
- Zieh-Auswahlen mit der linken Maustaste bieten jetzt sowohl *Kopieren* (`Ctrl+C`) als auch *Bearbeiten* (`Enter`), während Rechts-Ziehen und Rechtsklicks Auswahlwerkzeuge mit *QR scannen* öffnen (kopiert dekodierten Text und bietet das Öffnen von `http`/`https`-Links an).
- Schärfere Multi-Output-Vorschauen, getrennter Farbwähler-Modus und auf den Startbildschirm begrenztes Ziehen von Bereichen.
- Zeigerhinweise neben der Lupe im Bereichsmodus, sofortige `Esc`-Verarbeitung bei Overlay-Fokus, Größenänderungs-Cursor an Auswahlgriffen im Editor, Unterstützung für benannte Hyprland-Arbeitsbereiche sowie ein Griff für die angedockte Aufnahme-Werkzeugleiste.
- Einstellungen auf vereinheitlichte MD3E-Auswahlsteuerelemente aus `remya_ui` aktualisiert (erfordert Remy'a Core `v0.3.0`).
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[Versionshinweise auf GitHub]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Das gemeinsame Material-Design greift nun, bevor Aufnahme-, Editor- und Einstellungsfenster erscheinen.
- Flüssigere Bildbearbeitung sowie bildweises Springen und Zuschnitt-Griffe in der Zeitleiste des Videoeditors.
- Klarere Audio-Schalter in der Aufnahme-Werkzeugleiste und flüssigeres Ziehen der Werkzeugleiste.
- Die Aufnahme erholt sich zuverlässiger, wenn ein Helfer nicht mehr reagiert.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[Versionshinweise auf GitHub]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Neues eigenes Einstellungsfenster (`remya_screen_capture --settings`); Aufnahme- und Farbwähler-Einstellungen werden nun von Remy'a Core verwaltet.
- Der Bildschirm friert nun ein, während das Aufnahme-Overlay startet.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[Versionshinweise auf GitHub]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- Erste Beta: Bereichs-, Fenster- und Scroll-Screenshots, Markierungseditor, Bildschirmaufnahme mit Live-Zeichnen, Videoschnitt und -export sowie Farbwähler.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[Versionshinweise auf GitHub]
