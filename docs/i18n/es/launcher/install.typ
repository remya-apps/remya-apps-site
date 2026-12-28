#import "/components.typ": *

#title[Instalar y actualizar]

#app-meta("launcher")

Launcher requiere #link("/docs/core")[Remy'a Core] `v0.7.0`. Instala o actualiza Core primero y luego Launcher. El módulo de NixOS lo incluye.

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
  tab("NixOS (flake)", [
    Añade el lanzamiento de Launcher a las entradas del `flake.nix` de tu sistema y su módulo a la lista `modules`. El módulo ya incluye el Core correspondiente, así que no añades Core por tu cuenta:
    #nix-install("launcher")
    Luego reconstruye, usando tu propio nombre de host:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    `ripgrep`, `wl-clipboard` y los demás asistentes vienen con el paquete.
  ]),
  tab("Otros Linux (Archivo de lanzamiento)", [
    Instala Core `v0.7.0` primero, luego descarga `remya_launcher-0.5.0-linux-x86_64.tar.zst` y `SHA256SUMS` desde #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub Releases] y ejecuta:
    #archive-install("launcher")
    Asegúrate de que `gtk-layer-shell` e `inter-font` estén instalados en tu sistema, además de `ripgrep` y `wl-clipboard` si quieres búsqueda en el contenido de archivos y *Copiar archivo*.
  ]),
)

= Activar asistentes en segundo plano

Launcher usa servicios de usuario en segundo plano para mantener actualizada tu lista de aplicaciones instaladas, registrar el historial del portapapeles y, opcionalmente, precalentar la ventana cuando *Inicio rápido* está activado en #link("/docs/launcher/settings")[Configuración]. El instalador y el módulo de NixOS los activan automáticamente. En otras configuraciones, puedes activarlos manualmente:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= Configurar atajos de teclado

Abre *Atajos* con `remya_launcher --settings shortcuts` y graba allí los atajos de escritorio. Un toque en Super por sí solo se guarda como atajo al soltar. También puedes añadir las mismas asignaciones a mano en Hyprland (`~/.config/hypr/hyprland.lua`). Un toque en #kbd("Super") por sí solo abre o cierra Launcher, y #kbd("Super") + #kbd("V") abre el historial del portapapeles:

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
  En NixOS y con los paquetes de AUR, Launcher está en tu `PATH`. Cambia la primera línea a `local launcher = "remya_launcher"`.
]

Los atajos para moverte dentro de Launcher están en la página #link("/docs/launcher/search")[Buscar y abrir]. Esas combinaciones son los valores predeterminados, y puedes cambiarlas en la misma página Atajos.

= Actualizar

Actualiza con tu asistente de AUR (por ejemplo `paru -Syu`) o repite los pasos del archivo con un lanzamiento más reciente. Actualiza siempre Core antes que Launcher.

En NixOS, cambia la versión en la URL del lanzamiento de tu `flake.nix` y reconstruye. Si usas varias aplicaciones Remy'a, actualízalas juntas para que compartan el mismo Core.
