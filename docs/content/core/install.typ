#import "/components.typ": *

#title[Install & update]

#app-meta("core")

= Install

#tabs(
  tab("Arch Linux (AUR)", [
    Install the prebuilt binary package:
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
    Or build from source:
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Every Remy'a app's NixOS module already includes Core, so you only need this to install Core on its own. Add the release to the inputs of your system's `flake.nix` and its module to your `modules` list:
    #nix-install("core")
    Then rebuild, using your own host name:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("Other Linux (Release archive)", [
    Download `remya_core-0.6.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[GitHub Releases]. Check the download, unpack it and run the installer:
    #archive-install("core")
    To also install the optional system updater:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core starts automatically with your session. There is nothing else to set up. Sensor-based #link("/docs/core/automatic-brightness")[automatic brightness] needs `iio-sensor-proxy`. External monitor brightness still needs `ddcutil`.

= Update

If you installed from the AUR, update with your AUR helper as usual. Update Core first, before any other Remy'a app.

On NixOS, change the version in the release URL in your `flake.nix` and rebuild. If you use several Remy'a apps, update them together so they share the same Core. The optional system updater is for Arch Linux only.

#note[
  *Coming from the old all-in-one Settings package?* Your existing configuration is not moved over automatically. Follow #link("https://github.com/remya-apps/remya-core/blob/v0.6.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration] to move the files by hand.
]
