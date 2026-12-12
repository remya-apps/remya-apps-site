#import "/components.typ": *

#title[Installation & Updates]

#app-meta("screen-capture")

Screen Capture erfordert #link("/docs/core")[Remy'a Core] `v0.4.0`. Installiere oder aktualisiere zuerst Core und danach Screen Capture.

= Installation

#tabs(
  tab("Arch Linux (AUR)", [
    Installiere Core und Screen Capture als vorkompilierte Binärpakete:
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
    Oder baue sie aus dem Quellcode:
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
    Installiere die erforderlichen Systempakete (die zweite Zeile wird nur für Bildschirmaufnahmen und den Videoeditor benötigt):
    #raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")
  ]),
  tab("Anderes Linux (Release-Archiv)", [
    Installiere zuerst Core, lade dann `remya_screen_capture-0.5.0-linux-x86_64.tar.zst` und `SHA256SUMS` von #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[GitHub Releases] herunter und führe aus:
    #archive-install("screen-capture")
    Stelle sicher, dass deine Distribution `grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `inter-font` und `fontconfig` bereitstellt — sowie `gpu-screen-recorder`, `ffmpeg`, `mpv` und `libepoxy`, falls du Bildschirmaufnahmen und Videoschnitt nutzt.
  ]),
)

= Tastenkombinationen einrichten

Füge diese Zeilen zu deiner Hyprland-Konfiguration (`~/.config/hypr/hyprland.lua`) hinzu, um Screen Capture per Tastendruck zu öffnen:

```lua
-- Screenshot
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("remya_screen_capture"))

-- Screen recording (press again to stop)
hl.bind("SUPER + R", hl.dsp.exec_cmd("remya_screen_capture record"))

-- Color picker
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("remya_screen_capture color"))

-- Current screen, text and QR
hl.bind("Print", hl.dsp.exec_cmd("remya_screen_capture screen"))
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("remya_screen_capture text"))
hl.bind("SUPER + SHIFT + Q", hl.dsp.exec_cmd("remya_screen_capture qr"))
```

#tip[
  Wenn nichts passiert, findet Hyprland die App möglicherweise nicht. Ersetze `remya_screen_capture` durch den vollständigen Pfad `~/.local/bin/remya_screen_capture`.
]

#table(
  columns: 2,
  table.header([Tastenkürzel], [Funktion]),
  [#kbd("Super") + #kbd("Shift") + #kbd("S")], [Einen Screenshot aufnehmen.],
  [#kbd("Super") + #kbd("R")], [Einen Aufnahmebereich wählen oder die laufende Aufnahme beenden.],
  [#kbd("Super") + #kbd("Shift") + #kbd("C")], [Den Farbwähler öffnen.],
  [#kbd("Print")], [Den Bildschirm unter dem Zeiger aufnehmen.],
  [#kbd("Super") + #kbd("Shift") + #kbd("T")], [Text aus einem Bereich oder Fenster kopieren.],
  [#kbd("Super") + #kbd("Shift") + #kbd("Q")], [Einen QR-Code in einem Bereich oder Fenster scannen.],
)

Tastenkürzel innerhalb der App sind auf den Seiten #link("/docs/screen-capture/screenshots")[Screenshots], #link("/docs/screen-capture/recording")[Aufnahme] und #link("/docs/screen-capture/color-picker")[Farbwähler] aufgeführt.

= Aktualisierung

Aktualisiere mit deinem AUR-Helper (zum Beispiel `paru -Syu`) oder wiederhole die Archiv-Schritte mit einem neueren Release.
