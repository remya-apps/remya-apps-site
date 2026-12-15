#import "/components.typ": *

#title[Installation & Updates]

#app-meta("bar")

#note[
  Bar `v0.5.0` erfordert #link("/docs/core")[Remy'a Core] `v0.5.0`. Installiere oder aktualisiere zuerst Core und danach Bar. Das NixOS-Modul enthält es bereits.
]

= Installation

#tabs(
  tab("Arch Linux (AUR)", [
    Installiere Core und Bar als vorkompilierte Binärpakete:
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
    Oder baue sie aus dem Quellcode:
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("NixOS (Flake)", [
    Füge das Bar-Release zu den Inputs der `flake.nix` deines Systems und dessen Modul zu deiner `modules`-Liste hinzu. Das Modul enthält bereits das passende Core, du fügst Core also nicht selbst hinzu:
    #nix-install("bar")
    Baue danach neu, mit deinem eigenen Hostnamen:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("Anderes Linux (Release-Archiv)", [
    Installiere zuerst Core, lade dann `remya_bar-0.5.0-linux-x86_64.tar.zst` und `SHA256SUMS` von #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[GitHub Releases] herunter. Prüfe den Download, entpacke das Archiv und führe das Installationsskript aus:
    #archive-install("bar")
  ]),
)

Unter Arch Linux installiere für die GPU-Auslastung auf NVIDIA-Karten zusätzlich `nvidia-utils`. Für KI-Abo-Nutzungsringe installiere `codexbar-cli`. Beides ist optional.

= Automatisch starten

Nach der Installation startet Bar von selbst, sobald du dich in deiner grafischen Sitzung anmeldest. Um das auszuschalten und Bar jetzt zu stoppen:

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

Um es wieder einzuschalten:

#raw("systemctl --user enable --now top.remya.bar.service", block: true, lang: "fish")

Unter NixOS gehören Dienste zu deiner Systemkonfiguration. Damit Bar nicht von selbst startet, füge Folgendes zu `configuration.nix` hinzu (`lib` muss unter den Argumenten stehen) und baue neu:

```nix
systemd.user.services."top.remya.bar".wantedBy = lib.mkForce [ ];
```

= Tastenkombinationen einrichten

Um Bar über deine Tastatur zu steuern, füge die folgenden Bindungen zu deiner Hyprland-Konfiguration (`~/.config/hypr/hyprland.lua`) hinzu, damit deine Tasten die Schnelleinstellungen öffnen und die Lautstärke- und Helligkeits-Pop-ups einblenden. Jede Bindung teilt Bar einfach mit, welche Taste gedrückt wurde.

#note[
  Die Bindungen nutzen `gdbus`, das NixOS nicht standardmäßig installiert. Füge zuerst `environment.systemPackages = [ pkgs.glib ];` zu `configuration.nix` hinzu.
]

#kbd("Super") + #kbd("A") schaltet die Seitenleiste für die Schnelleinstellungen um. Die Medien- und Helligkeitstasten deiner Tastatur ändern Lautstärke und Helligkeit und zeigen Bars Pop-up; sie funktionieren auch bei gesperrtem Bildschirm, und Lautstärke sowie Helligkeit wiederholen sich beim Gedrückthalten. Du kannst die Regler der Lautstärke- und Helligkeits-Pop-ups auch direkt mit der Maus ziehen.

```lua
local barShortcutSignal = 'gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.'

-- Toggle Quick Settings sidebar
hl.bind(
    "SUPER + A",
    hl.dsp.exec_cmd(barShortcutSignal .. 'ToggleSidebar "$HYPRLAND_INSTANCE_SIGNATURE"')
)

-- Volume and brightness keybindings
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeMute "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true }
)
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
```

== Flüssige Panel-Animationen

Das Benachrichtigungspanel und die Seitenleiste für Schnelleinstellungen animieren sich selbst. Füge diese Regel hinzu, damit Hyprlands eigene Öffnungsanimation nicht darüber abgespielt wird und sie staucht oder überschwingen lässt:

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

Die Schrittweiten für Lautstärke und Helligkeit kannst du in den #link("/docs/bar/settings")[Einstellungen] ändern.

= Aktualisierung

Wenn du über das AUR installiert hast, aktualisiere wie gewohnt mit deinem AUR-Helper. Aktualisiere immer zuerst Core und danach Bar.

Unter NixOS änderst du die Version in der Release-URL in deiner `flake.nix` und baust neu. Wenn du mehrere Remy'a-Apps nutzt, aktualisiere sie gemeinsam, damit sie dasselbe Core teilen.
