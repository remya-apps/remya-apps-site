#import "/components.typ": *

#title[Installation & Updates]

#app-meta("screen-capture")

Screen Capture erfordert #link("/docs/core")[Remy'a Core] `v0.6.0`. Installiere oder aktualisiere zuerst Core und danach Screen Capture. Das NixOS-Modul enthält es bereits.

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
  tab("NixOS (Flake)", [
    Füge das Screen-Capture-Release zu den Inputs der `flake.nix` deines Systems und dessen Modul zu deiner `modules`-Liste hinzu. Das Modul enthält bereits das passende Core, du fügst Core also nicht selbst hinzu:
    #nix-install("screen-capture")
    Baue danach neu, mit deinem eigenen Hostnamen:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    Die Werkzeuge für Screenshots, Aufnahme und Videoschnitt gehören zum Paket.
  ]),
  tab("Anderes Linux (Release-Archiv)", [
    Installiere zuerst Core, lade dann `remya_screen_capture-0.7.0-linux-x86_64.tar.zst` und `SHA256SUMS` von #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[GitHub Releases] herunter und führe aus:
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

-- Screen ruler
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("remya_screen_capture ruler"))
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
  [#kbd("Super") + #kbd("Shift") + #kbd("M")], [Mit dem Bildschirmlineal messen.],
)

Tastenkürzel innerhalb der App sind auf den Seiten #link("/docs/screen-capture/screenshots")[Screenshots], #link("/docs/screen-capture/recording")[Aufnahme], #link("/docs/screen-capture/color-picker")[Farbwähler] und #link("/docs/screen-capture/ruler")[Bildschirmlineal] aufgeführt.

= Aktualisierung

Bevor du aktualisierst, beende jede Aufnahme und schließe Screen Capture. Läuft der Schnellstart, stoppe ihn mit `systemctl --user stop top.remya.screen_capture.gui.service`. Das Installationsskript startet den Dienst in einer aktiven grafischen Sitzung wieder. Installiere oder aktualisiere zuerst Core `v0.6.0`.

Aktualisiere mit deinem AUR-Helper (zum Beispiel `paru -Syu`) oder wiederhole die Archiv-Schritte mit einem neueren Release.

Unter NixOS änderst du die Version in der Release-URL in deiner `flake.nix` und baust neu. Wenn du mehrere Remy'a-Apps nutzt, aktualisiere sie gemeinsam, damit sie dasselbe Core teilen.
