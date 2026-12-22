#import "/components.typ": *

#title[Erste Schritte]

Remy'a Apps ist eine Suite von Desktop-Apps in Material Design 3 Expressive für Hyprland. Jede App wird eigenständig installiert und ausgeführt, sodass du nur die Apps auswählen kannst, die du möchtest.

= Die Apps

- #link("/docs/bar")[*Bar*] — eine Statusleiste mit Arbeitsbereichen, Mediensteuerung, Systemmonitor, Timern, einer Ablage, KI-Nutzungsanzeige, Benachrichtigungen, Lautstärke- und Helligkeitseinblendungen sowie Schnelleinstellungen.
- #link("/docs/screen-capture")[*Screen Capture*] — Screenshots (einschließlich Scroll-Aufnahmen, automatisch oder von Hand, und des aktuellen Bildschirms), Offline-Texterkennung, QR-Scan, ein Markierungseditor, Bildschirmaufnahmen mit Schnittfunktion, ein Farbwähler und ein Bildschirmlineal.
- #link("/docs/launcher")[*Launcher*] — ein tastaturzentrierter Launcher für Apps, Dateien, Websuche, offene Fenster, einen Taschenrechner (einschließlich Datum und Währungen), Emojis und Symbole sowie Zwischenablageverlauf.
- #link("/docs/settings")[*Settings*] — eine Systemeinstellungs-App für deinen Desktop sowie ein Schnellzugriff auf die eigenen Einstellungen jeder installierten Remy'a-App.

Jede App benötigt außerdem *Remy'a Core*. Du wählst es nicht wie die Apps oben einzeln aus: Es ist ein kleiner Hintergrunddienst, der einmalig zusammen mit einer beliebigen App installiert wird und dein Design, dein Konto sowie deine Einstellungen zwischen ihnen synchron hält. Weitere Informationen findest du unter #link("/docs/core")[Core].

= Voraussetzungen

- Arch Linux, NixOS oder eine andere Linux-Distribution auf einem 64-Bit-PC (`x86_64`).
- Eine Hyprland-Sitzung.
- Unter Arch Linux ein AUR-Helper wie `paru` oder `yay`. Unter NixOS eine flake-basierte Systemkonfiguration. Auf anderen Distributionen installierst du über die herunterladbaren Release-Archive.

= Reifegrad

#note[
  Die Suite ist noch jung und der Reifegrad variiert je nach App. Core, Bar, Screen Capture und Launcher befinden sich in der *Beta*. Settings ist eine *Dev*-Vorschau. Rechne mit Ecken und Kanten, und installiere oder aktualisiere Core immer vor den Apps.
]

= Nächste Schritte

- #link("/docs/start/install")[Installiere] die gewünschten Apps.
- Lies in den #link("/docs/start/release-notes")[Versionshinweisen], was sich kürzlich geändert hat.
