#import "/components.typ": *

#title[Instalar y actualizar]

#app-meta("settings")

Settings necesita #link("/docs/core")[Remy'a Core `v0.5.0`]. Instala o actualiza Core primero. El módulo de NixOS lo incluye.

= Instalar

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Añade el lanzamiento de Settings a las entradas del `flake.nix` de tu sistema y su módulo a la lista `modules`. El módulo ya incluye el Core correspondiente, así que no añades Core por tu cuenta:
    #nix-install("settings")
    Luego reconstruye, usando tu propio nombre de host:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    NixOS gestiona las actualizaciones del sistema y los cambios de todo el sistema a través de tu configuración, así que los controles de Settings que necesitan derechos de administrador no están disponibles.
  ]),
  tab("Otros Linux (Archivo de lanzamiento)", [
    Instala Core `v0.5.0` primero. Luego descarga `remya_settings-0.1.0-dev.20261214.0-linux-x86_64.tar.zst` y `SHA256SUMS` desde #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[GitHub Releases] y ejecuta:
    #archive-install("settings")
  ]),
)

#note[
  La vista previa de cámara bajo *Bluetooth y dispositivos* necesita `pipewire` y `gstreamer` 1.28 o superior con sus complementos base.
]

= Abrir Settings

Inicia *Remy'a Settings* desde tu menú de aplicaciones, o ejecuta:

#raw("remya_settings", block: true, lang: "fish")

También puedes usar `gtk-launch top.remya.settings`.

= Configurar atajos de teclado

Opcionalmente añade un atajo en `~/.config/hypr/hyprland.lua` para abrir Settings desde cualquier parte:

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= Actualizar

Si instalaste desde el AUR, actualiza con tu asistente de AUR como de costumbre. Actualiza siempre Core antes que Settings.

En NixOS, cambia la versión en la URL del lanzamiento de tu `flake.nix` y reconstruye. Si usas varias aplicaciones Remy'a, actualízalas juntas para que compartan el mismo Core.
