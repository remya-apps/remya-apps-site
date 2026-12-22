#import "/components.typ": *

#title[Install & update]

#app-meta("screen-capture")

Screen Capture requires #link("/docs/core")[Remy'a Core] `v0.6.0`. Install or update Core first, then Screen Capture. The NixOS module includes it.

= Install

#tabs(
  tab("Arch Linux (AUR)", [
    Install Core and Screen Capture as prebuilt binary packages:
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
    Or build from source:
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
    Install the required system packages (the second line is only needed for screen recording and the video editor):
    #raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Add the Screen Capture release to the inputs of your system's `flake.nix` and its module to your `modules` list. The module already includes the matching Core, so you don't add Core yourself:
    #nix-install("screen-capture")
    Then rebuild, using your own host name:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    The tools for screenshots, recording and video trimming come with the package.
  ]),
  tab("Other Linux (Release archive)", [
    Install Core first, then download `remya_screen_capture-0.7.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[GitHub Releases], and run:
    #archive-install("screen-capture")
    Make sure your distribution provides `grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `inter-font`, and `fontconfig`, plus `gpu-screen-recorder`, `ffmpeg`, `mpv`, and `libepoxy` if you use screen recording and video trimming.
  ]),
)

= Set up keyboard bindings

Add these lines to your Hyprland configuration (`~/.config/hypr/hyprland.lua`) to open Screen Capture with a key press:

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
  If nothing happens, Hyprland may not find the app. Replace `remya_screen_capture` with the full path `~/.local/bin/remya_screen_capture`.
]

#table(
  columns: 2,
  table.header([Shortcut], [What it does]),
  [#kbd("Super") + #kbd("Shift") + #kbd("S")], [Take a screenshot.],
  [#kbd("Super") + #kbd("R")], [Choose an area to record, or stop the current recording.],
  [#kbd("Super") + #kbd("Shift") + #kbd("C")], [Open the color picker.],
  [#kbd("Print")], [Capture the screen under the pointer.],
  [#kbd("Super") + #kbd("Shift") + #kbd("T")], [Copy text from a region or window.],
  [#kbd("Super") + #kbd("Shift") + #kbd("Q")], [Scan a QR code in a region or window.],
  [#kbd("Super") + #kbd("Shift") + #kbd("M")], [Measure with the screen ruler.],
)

Shortcuts inside the app are listed on the #link("/docs/screen-capture/screenshots")[screenshots], #link("/docs/screen-capture/recording")[recording], #link("/docs/screen-capture/color-picker")[color picker] and #link("/docs/screen-capture/ruler")[screen ruler] pages.

= Update

Before upgrading, finish any recording and close Screen Capture. If Fast startup is running, stop it with `systemctl --user stop top.remya.screen_capture.gui.service`. The installer starts the service again in an active graphical session. Install or update Core `v0.6.0` first.

Update with your AUR helper (for example `paru -Syu`), or repeat the archive steps with a newer release.

On NixOS, change the version in the release URL in your `flake.nix` and rebuild. If you use several Remy'a apps, update them together so they share the same Core.
