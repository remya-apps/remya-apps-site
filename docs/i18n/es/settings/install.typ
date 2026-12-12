#import "/components.typ": *

#title[Instalar y actualizar]

#app-meta("settings")

Settings necesita #link("/docs/core")[Remy'a Core `v0.4.0`]. Instala o actualiza Core primero.

= Instalar

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("Otros Linux (Archivo de lanzamiento)", [
    Instala Core `v0.4.0` primero. Luego descarga `remya_settings-0.1.0-dev.20261204.0-linux-x86_64.tar.zst` y `SHA256SUMS` desde #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[GitHub Releases] y ejecuta:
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
