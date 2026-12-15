#import "/components.typ": *

#title[Installation & Updates]

#app-meta("launcher")

Launcher erfordert #link("/docs/core")[Remy'a Core] `v0.5.0`. Installiere oder aktualisiere zuerst Core und danach Launcher. Das NixOS-Modul enthält es bereits.

= Installation

#tabs(
  tab("Arch Linux (AUR)", [
    Installiere Core und Launcher als vorkompilierte Binärpakete:
    #raw("paru -S remya-core-bin remya-launcher-bin", block: true, lang: "fish")
    Oder baue sie aus dem Quellcode:
    #raw("paru -S remya-core remya-launcher", block: true, lang: "fish")
    Installiere die erforderlichen Systempakete und optionalen Helfer (`ripgrep` ermöglicht die Suche in Dateiinhalten; `wl-clipboard` aktiviert die Aktion *Datei kopieren*):
    #raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")
  ]),
  tab("NixOS (Flake)", [
    Füge das Launcher-Release zu den Inputs der `flake.nix` deines Systems und dessen Modul zu deiner `modules`-Liste hinzu. Das Modul enthält bereits das passende Core, du fügst Core also nicht selbst hinzu:
    #nix-install("launcher")
    Baue danach neu, mit deinem eigenen Hostnamen:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    `ripgrep`, `wl-clipboard` und die übrigen Helfer gehören zum Paket.
  ]),
  tab("Anderes Linux (Release-Archiv)", [
    Installiere zuerst Core `v0.5.0`, lade dann `remya_launcher-0.3.0-linux-x86_64.tar.zst` und `SHA256SUMS` von #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[GitHub Releases] herunter und führe aus:
    #archive-install("launcher")
    Stelle sicher, dass `gtk-layer-shell` und `inter-font` auf deinem System installiert sind — sowie `ripgrep` und `wl-clipboard`, wenn du die Dateiinhalts-Suche und *Datei kopieren* nutzen möchtest.
  ]),
)

= Hintergrundhelfer einschalten

Launcher nutzt Hintergrund-Benutzerdienste, um deine Liste installierter Apps aktuell zu halten, den Zwischenablageverlauf aufzuzeichnen und das Fenster optional vorzuwärmen, wenn *Schnellstart* in den #link("/docs/launcher/settings")[Einstellungen] aktiviert ist. Das Installationsprogramm und das NixOS-Modul aktivieren sie automatisch. In anderen Setups kannst du sie manuell aktivieren:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= Tastenkombinationen einrichten

Füge dies zu deiner Hyprland-Konfiguration (`~/.config/hypr/hyprland.lua`) hinzu. Ein kurzes Antippen von #kbd("Super") öffnet oder schließt Launcher, und #kbd("Super") + #kbd("V") öffnet den Zwischenablageverlauf:

```lua
local launcher = '"$HOME/.local/bin/remya_launcher"'
local toggle = hl.dsp.exec_cmd(launcher .. " --toggle")

for _, key in ipairs({ "SUPER_L", "SUPER_R" }) do
    hl.unbind("SUPER + " .. key)
    hl.bind(key, toggle, { release = true, description = "Remya: Toggle launcher" })
end

hl.bind("SUPER + V", hl.dsp.exec_cmd(launcher .. " --clipboard"),
    { description = "Remya: Open clipboard history" })
```

#tip[
  Unter NixOS und mit den AUR-Paketen liegt Launcher auf deinem `PATH`. Ändere die erste Zeile zu `local launcher = "remya_launcher"`.
]

Tastenkürzel zur Navigation innerhalb von Launcher findest du auf der Seite #link("/docs/launcher/search")[Suchen & Starten].

= Aktualisierung

Aktualisiere mit deinem AUR-Helper (zum Beispiel `paru -Syu`) oder wiederhole die Archiv-Schritte mit einem neueren Release. Aktualisiere immer zuerst Core und danach Launcher.

Unter NixOS änderst du die Version in der Release-URL in deiner `flake.nix` und baust neu. Wenn du mehrere Remy'a-Apps nutzt, aktualisiere sie gemeinsam, damit sie dasselbe Core teilen.
