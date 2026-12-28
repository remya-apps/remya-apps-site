#import "/components.typ": *

#title[Install & update]

#app-meta("launcher")

Launcher requires #link("/docs/core")[Remy'a Core] `v0.7.0`. Install or update Core first, then Launcher. The NixOS module includes it.

= Install

#tabs(
  tab("Arch Linux (AUR)", [
    Install Core and Launcher as prebuilt binary packages:
    #raw("paru -S remya-core-bin remya-launcher-bin", block: true, lang: "fish")
    Or build from source:
    #raw("paru -S remya-core remya-launcher", block: true, lang: "fish")
    Install the required system packages and optional helpers (`ripgrep` lets you search inside file contents; `wl-clipboard` enables the *Copy file* action):
    #raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Add the Launcher release to the inputs of your system's `flake.nix` and its module to your `modules` list. The module already includes the matching Core, so you don't add Core yourself:
    #nix-install("launcher")
    Then rebuild, using your own host name:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    `ripgrep`, `wl-clipboard` and the other helpers come with the package.
  ]),
  tab("Other Linux (Release archive)", [
    Install Core `v0.7.0` first, then download `remya_launcher-0.5.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub Releases], and run:
    #archive-install("launcher")
    Make sure `gtk-layer-shell` and `inter-font` are installed on your system, plus `ripgrep` and `wl-clipboard` if you want file-content search and *Copy file*.
  ]),
)

= Turn on background helpers

Launcher uses background user services to keep your installed-apps list up to date, record clipboard history, and optionally prewarm the window when *Fast startup* is enabled in #link("/docs/launcher/settings")[Settings]. The installer and the NixOS module enable them automatically. On other setups, you can enable them manually:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= Set up keyboard bindings

Open *Shortcuts* with `remya_launcher --settings shortcuts` and record the desktop shortcuts there. A tap of Super on its own is saved as a release shortcut. You can also add the same bindings by hand in Hyprland (`~/.config/hypr/hyprland.lua`). A tap of #kbd("Super") on its own opens or closes Launcher, and #kbd("Super") + #kbd("V") opens clipboard history:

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
  On NixOS and with the AUR packages, Launcher is on your `PATH`. Change the first line to `local launcher = "remya_launcher"`.
]

Shortcuts for moving around inside Launcher are on the #link("/docs/launcher/search")[Search & launch] page. Those combinations are the defaults, and you can change them on the same Shortcuts page.

= Update

Update with your AUR helper (for example `paru -Syu`), or repeat the archive steps with a newer release. Always update Core before Launcher.

On NixOS, change the version in the release URL in your `flake.nix` and rebuild. If you use several Remy'a apps, update them together so they share the same Core.
