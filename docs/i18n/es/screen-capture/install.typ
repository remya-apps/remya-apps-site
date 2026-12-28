#import "/components.typ": *

#title[Instalar y actualizar]

#app-meta("screen-capture")

Screen Capture requiere #link("/docs/core")[Remy'a Core] `v0.7.0`. Instala o actualiza Core primero y luego Screen Capture. El módulo de NixOS lo incluye.

= Instalar

#tabs(
  tab("Arch Linux (AUR)", [
    Instala Core y Screen Capture como paquetes binarios precompilados:
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
    O compila desde el código fuente:
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
    Instala los paquetes del sistema necesarios (la segunda línea solo hace falta para la grabación de pantalla y el editor de vídeo):
    #raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Añade el lanzamiento de Screen Capture a las entradas del `flake.nix` de tu sistema y su módulo a la lista `modules`. El módulo ya incluye el Core correspondiente, así que no añades Core por tu cuenta:
    #nix-install("screen-capture")
    Luego reconstruye, usando tu propio nombre de host:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    Las herramientas de capturas, grabación y recorte de vídeo vienen con el paquete.
  ]),
  tab("Otros Linux (Archivo de lanzamiento)", [
    Instala Core primero, luego descarga `remya_screen_capture-0.8.0-linux-x86_64.tar.zst` y `SHA256SUMS` desde #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[GitHub Releases] y ejecuta:
    #archive-install("screen-capture")
    Asegúrate de que tu distribución proporcione `grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `inter-font` y `fontconfig`, además de `gpu-screen-recorder`, `ffmpeg`, `mpv` y `libepoxy` si usas grabación de pantalla y recorte de vídeo.
  ]),
)

= Configurar atajos de teclado

Añade estas líneas a tu configuración de Hyprland (`~/.config/hypr/hyprland.lua`) para abrir Screen Capture con una pulsación de tecla:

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
  Si no ocurre nada, puede que Hyprland no encuentre la aplicación. Reemplaza `remya_screen_capture` por la ruta completa `~/.local/bin/remya_screen_capture`.
]

#table(
  columns: 2,
  table.header([Atajo], [Qué hace]),
  [#kbd("Super") + #kbd("Shift") + #kbd("S")], [Hacer una captura de pantalla.],
  [#kbd("Super") + #kbd("R")], [Elegir un área para grabar o detener la grabación actual.],
  [#kbd("Super") + #kbd("Shift") + #kbd("C")], [Abrir el selector de color.],
  [#kbd("Print")], [Capturar la pantalla bajo el puntero.],
  [#kbd("Super") + #kbd("Shift") + #kbd("T")], [Copiar texto de una región o ventana.],
  [#kbd("Super") + #kbd("Shift") + #kbd("Q")], [Escanear un código QR en una región o ventana.],
  [#kbd("Super") + #kbd("Shift") + #kbd("M")], [Medir con la regla de pantalla.],
)

Los atajos dentro de la aplicación se enumeran en las páginas de #link("/docs/screen-capture/screenshots")[capturas de pantalla], #link("/docs/screen-capture/recording")[grabación], #link("/docs/screen-capture/color-picker")[selector de color] y #link("/docs/screen-capture/ruler")[regla de pantalla].

= Actualizar

Antes de actualizar, termina cualquier grabación y cierra Screen Capture. Si el inicio rápido está en ejecución, deténlo con `systemctl --user stop top.remya.screen_capture.gui.service`. El instalador vuelve a iniciar el servicio en una sesión gráfica activa. Instala o actualiza Core `v0.7.0` primero.

Actualiza con tu asistente de AUR (por ejemplo `paru -Syu`) o repite los pasos del archivo con un lanzamiento más reciente.

En NixOS, cambia la versión en la URL del lanzamiento de tu `flake.nix` y reconstruye. Si usas varias aplicaciones Remy'a, actualízalas juntas para que compartan el mismo Core.
