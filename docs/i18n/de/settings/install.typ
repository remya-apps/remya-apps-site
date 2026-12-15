#import "/components.typ": *

#title[Installation & Updates]

#app-meta("settings")

Settings benötigt #link("/docs/core")[Remy'a Core `v0.5.0`]. Installiere oder aktualisiere Core zuerst. Das NixOS-Modul enthält es bereits.

= Installation

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("NixOS (Flake)", [
    Füge das Settings-Release zu den Inputs der `flake.nix` deines Systems und dessen Modul zu deiner `modules`-Liste hinzu. Das Modul enthält bereits das passende Core, du fügst Core also nicht selbst hinzu:
    #nix-install("settings")
    Baue danach neu, mit deinem eigenen Hostnamen:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    NixOS verwaltet System-Updates und systemweite Änderungen über deine Konfiguration, daher sind Settings-Steuerelemente, die Administratorrechte benötigen, nicht verfügbar.
  ]),
  tab("Anderes Linux (Release-Archiv)", [
    Installiere zuerst Core `v0.5.0`. Lade dann `remya_settings-0.1.0-dev.20261214.0-linux-x86_64.tar.zst` und `SHA256SUMS` von #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[GitHub Releases] herunter und führe Folgendes aus:
    #archive-install("settings")
  ]),
)

#note[
  Die Kameravorschau unter *Bluetooth & Geräte* benötigt `pipewire` und `gstreamer` 1.28 oder neuer samt Base-Plugins.
]

= Settings öffnen

Starte *Remy'a Settings* über dein Anwendungsmenü oder führe aus:

#raw("remya_settings", block: true, lang: "fish")

Du kannst auch `gtk-launch top.remya.settings` verwenden.

= Tastenkombinationen einrichten

Füge optional ein Kürzel in `~/.config/hypr/hyprland.lua` hinzu, um Settings von überall aus zu öffnen:

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= Aktualisierung

Wenn du über das AUR installiert hast, aktualisiere wie gewohnt mit deinem AUR-Helper. Aktualisiere immer zuerst Core und danach Settings.

Unter NixOS änderst du die Version in der Release-URL in deiner `flake.nix` und baust neu. Wenn du mehrere Remy'a-Apps nutzt, aktualisiere sie gemeinsam, damit sie dasselbe Core teilen.
