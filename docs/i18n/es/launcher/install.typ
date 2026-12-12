#import "/components.typ": *

#title[Instalar y actualizar]

#app-meta("launcher")

Launcher requiere #link("/docs/core")[Remy'a Core] `v0.4.0`. Instala o actualiza Core primero y luego Launcher.

= Instalar

#tabs(
  tab("Arch Linux (AUR)", [
    Instala Core y Launcher como paquetes binarios precompilados:
    #raw("paru -S remya-core-bin remya-launcher-bin", block: true, lang: "fish")
    O compila desde el código fuente:
    #raw("paru -S remya-core remya-launcher", block: true, lang: "fish")
    Instala los paquetes del sistema requeridos y los asistentes opcionales (`ripgrep` te permite buscar dentro del contenido de los archivos; `wl-clipboard` habilita la acción *Copiar archivo*):
    #raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")
  ]),
  tab("Otros Linux (Archivo de lanzamiento)", [
    Instala Core `v0.4.0` primero, luego descarga `remya_launcher-0.2.0-linux-x86_64.tar.zst` y `SHA256SUMS` desde #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[GitHub Releases] y ejecuta:
    #archive-install("launcher")
    Asegúrate de que `gtk-layer-shell` e `inter-font` estén instalados en tu sistema, además de `ripgrep` y `wl-clipboard` si quieres búsqueda en el contenido de archivos y *Copiar archivo*.
  ]),
)

= Activar asistentes en segundo plano

Launcher usa servicios de usuario en segundo plano para mantener actualizada tu lista de aplicaciones instaladas, registrar el historial del portapapeles y, opcionalmente, precalentar la ventana cuando *Inicio rápido* está activado en #link("/docs/launcher/settings")[Configuración]. El instalador los activa automáticamente, o puedes activarlos manualmente:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= Configurar atajos de teclado

Añade esto a tu configuración de Hyprland (`~/.config/hypr/hyprland.lua`). Un toque en #kbd("Super") por sí solo abre o cierra Launcher, y #kbd("Super") + #kbd("V") abre el historial del portapapeles:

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

Los atajos para moverte dentro de Launcher están en la página #link("/docs/launcher/search")[Buscar y abrir].

= Actualizar

Actualiza con tu asistente de AUR (por ejemplo `paru -Syu`) o repite los pasos del archivo con un lanzamiento más reciente. Actualiza siempre Core antes que Launcher.
