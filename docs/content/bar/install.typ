#import "/components.typ": *

#title[Install & update]

#app-meta("bar")

#note[
  Bar `v0.5.0` requires #link("/docs/core")[Remy'a Core] `v0.5.0`. Install or update Core first, then Bar. The NixOS module includes it.
]

= Install

#tabs(
  tab("Arch Linux (AUR)", [
    Install Core and Bar as prebuilt binary packages:
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
    Or build from source:
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Add the Bar release to the inputs of your system's `flake.nix` and its module to your `modules` list. The module already includes the matching Core, so you don't add Core yourself:
    #nix-install("bar")
    Then rebuild, using your own host name:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("Other Linux (Release archive)", [
    Install Core first, then download `remya_bar-0.5.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[GitHub Releases]. Check the download, unpack it and run the installer:
    #archive-install("bar")
  ]),
)

On Arch Linux, for GPU usage on NVIDIA cards, also install `nvidia-utils`. For AI subscription usage rings, install `codexbar-cli`. Both are optional.

= Start automatically

After installing, Bar starts on its own whenever you log in to your graphical session. To turn that off and stop Bar now:

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

To turn it back on:

#raw("systemctl --user enable --now top.remya.bar.service", block: true, lang: "fish")

On NixOS, services are part of your system configuration. To stop Bar from starting on its own, add this to `configuration.nix` (with `lib` among its arguments) and rebuild:

```nix
systemd.user.services."top.remya.bar".wantedBy = lib.mkForce [ ];
```

= Set up keyboard bindings

To control Bar from your keyboard, add the bindings below to your Hyprland config (`~/.config/hypr/hyprland.lua`) so your keys open Quick Settings and show the volume and brightness pop-ups. Each binding simply tells Bar which key was pressed.

#note[
  The bindings use `gdbus`, which NixOS doesn't install by default. Add `environment.systemPackages = [ pkgs.glib ];` to `configuration.nix` first.
]

#kbd("Super") + #kbd("A") toggles the Quick Settings sidebar. The media and brightness keys on your keyboard change volume and brightness and show Bar's pop-up; they also work while the screen is locked, and volume and brightness repeat while held. You can also drag the volume and brightness pop-up sliders directly with the mouse.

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

== Smooth panel animations

The notification panel and Quick Settings sidebar animate themselves. Add this rule so Hyprland's own open animation doesn't play on top and make them squash or overshoot:

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

You can change the volume and brightness step sizes in #link("/docs/bar/settings")[Settings].

= Update

If you installed from the AUR, update with your AUR helper as usual. Always update Core before Bar.

On NixOS, change the version in the release URL in your `flake.nix` and rebuild. If you use several Remy'a apps, update them together so they share the same Core.
