#import "/components.typ": *

#title[Konfiguration & Interna]

= Tech-Stack

Bar basiert auf Flutter (3.47.9) und Material Design 3 Expressive sowie Rust (2024 Edition) und `gtk-layer-shell`. Eine einzige Flutter-Engine steuert die monitorbezogenen Leisten, schwebenden Hover-/Klick-Karten (`BarPopup`), Tooltips und das eigenständige Einstellungsfenster.

Jede Leiste reserviert auf ihrem GDK-Monitor eine exklusive Ebene von 40 logischen Pixeln am Rand `top` oder `bottom`.

= Dateien und Dienste

Die Installation:

- legt das Bundle unter `$XDG_DATA_HOME/remya/remya_bar/` ab;
- fügt `remya_bar` zu `~/.local/bin` hinzu;
- registriert das Einstellungsschema von Bar bei Core unter `$XDG_DATA_HOME/remya/apps/remya-bar.json` (Einstellungen werden über Core als `AppPreferences('remya-bar')` gelesen);
- aktiviert die Benutzereinheit `top.remya.bar.service` unter `graphical-session.target`.

Der Benachrichtigungsverlauf wird in SQLite gespeichert. Der Ablagezustand liegt unter `$XDG_STATE_HOME/remya/bar/shelf.json`. Eingefügte Bilder liegen in `shelf-images/` daneben und werden entfernt, nachdem sie die Ablage verlassen haben und Rückgängig sie nicht mehr wiederherstellen kann.

= Abhängigkeiten

- *Erforderlich*: `gtk-layer-shell` (dynamisch gelinkt, LGPL), `wayland`, `libxkbcommon`, `sqlite`, `inter-font`, `noto-fonts-cjk`, `networkmanager`, `bluez` und Remy'a Core.
- *Optional*: `nvidia-utils` (`libnvidia-ml.so.1`, über NVML für NVIDIA-GPU-Werte genutzt) und `codexbar-cli` (das Binary `codexbar`, für KI-Kontingentringe).

Weitere Integrationen: Medien nutzen MPRIS; das Tray ist ein nativer StatusNotifierItem-(SNI)-Host und DBusMenu-Client; Software-Abdunklung nutzt `hyprsunset`; Google Kalender, Google Tasks und die Google-Profilbild-Synchronisierung nutzen die Google-OAuth-Integration von Core; die Schnelleinstellungen können die automatische Helligkeit von Core über den Helligkeitsregler umschalten.

= Layer-Namespaces & CLI

Das Benachrichtigungspanel und die Seitenleiste verwenden die Layer-Namespaces `top.remya.bar/notifications-panel` und `top.remya.bar/sidebar`; deaktiviere Hyprlands `layersIn`-Animation für sie (siehe #link("/docs/bar/install")[Installation & Updates]).

Befehlszeilen-Flags, Seiten-IDs der Einstellungen und D-Bus-Tastenkürzelsignale findest du unter #link("/docs/bar/cli")[Befehlszeile]. Das Bauen aus dem Quellcode steht unter #link("/docs/bar/development")[Entwicklung].
