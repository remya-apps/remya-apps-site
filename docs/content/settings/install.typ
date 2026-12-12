#import "/components.typ": *

#title[Install & update]

#app-meta("settings")

Settings needs #link("/docs/core")[Remy'a Core `v0.4.0`]. Install or update Core first. The NixOS module includes it.

= Install

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Add the Settings release to the inputs of your system's `flake.nix` and its module to your `modules` list. The module already includes the matching Core, so you don't add Core yourself:
    #nix-install("settings")
    Then rebuild, using your own host name:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    NixOS manages system updates and system-wide changes through your configuration, so Settings controls that need administrator rights are unavailable.
  ]),
  tab("Other Linux (Release archive)", [
    Install Core `v0.4.0` first. Then download `remya_settings-0.1.0-dev.20261204.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[GitHub Releases], and run:
    #archive-install("settings")
  ]),
)

#note[
  The camera preview under *Bluetooth & devices* needs `pipewire` and `gstreamer` 1.28 or newer with its base plugins.
]

= Open Settings

Start *Remy'a Settings* from your application menu, or run:

#raw("remya_settings", block: true, lang: "fish")

You can also use `gtk-launch top.remya.settings`.

= Set up keyboard bindings

Optionally add a shortcut in `~/.config/hypr/hyprland.lua` to open Settings from anywhere:

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= Update

If you installed from the AUR, update with your AUR helper as usual. Always update Core before Settings.

On NixOS, change the version in the release URL in your `flake.nix` and rebuild. If you use several Remy'a apps, update them together so they share the same Core.
