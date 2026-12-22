#import "/components.typ": *

#title[Architektur]

Core ist das gemeinsame Backend für jede Remy'a-App unter Hyprland (Rust 2024, D-Bus, Dart-CLI). Jede App spricht direkt über die versionierte Sitzungs-D-Bus-API `top.remya.Core1` unter `/top/remya/Core1`, statt von einer anderen GUI-App abzuhängen. So bleiben Bar, Screen Capture, Launcher und Settings voneinander entkoppelt.

#warning[
  Core befindet sich in der Beta. Schnittstellen und Konfigurationsschlüssel können sich zwischen Releases ändern.
]

= Komponenten

- *`remyad`*: der residente Rust-Daemon (ohne Flutter). Wird von `top.remya.core.service` unter `graphical-session.target` oder bei Bedarf über D-Bus-Aktivierung (`top.remya.Core1.service`) gestartet.
- *`remya`*: die Befehlszeilenschnittstelle, aus Dart kompiliert, mit voller Funktionsparität zu `top.remya.Core1`. Siehe die #link("/docs/core/cli")[CLI-Referenz].
- *`remya-core-update`*: ein dedizierter Root-Updater (`upgrade [--include-held]`). Er führt genau ein fest definiertes `pacman -Syu` über `pkexec` aus und bietet keine beliebigen Befehle oder Paketinstallationen an.
- *Client-Pakete*: `packages/remya_client`, ein reiner Dart-D-Bus-Client; `packages/remya_ui`, der gemeinsame Material-Design-Controller, Identitäts-Assets, Konto- und Profilbild-Steuerelemente, Datei- und Bildvorschauen sowie die gemeinsamen Einstellungssteuerelemente; und `packages/remya_file_icons`, die gemeinsamen Material-Symbole für Dateien und Ordner.
- *Automatische Helligkeit*: `remyad` kann die Hardware-Helligkeit anhand eines Lichtsensors, einer Tageslichtschätzung oder einer von dir gewählten Kamera anpassen. Sie startet deaktiviert.

Core speichert außerdem das gemeinsame Material-Design dauerhaft. Siehe #link("/docs/core/settings-model")[Einstellungsmodell] für die Speicherung von Einstellungen und #link("/docs/core/dbus-and-files")[D-Bus & Dateien] für Dateipfade.
