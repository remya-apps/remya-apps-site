#import "/components.typ": *

#title[Instalar y actualizar]

#app-meta("core")

= Instalar

#tabs(
  tab("Arch Linux (AUR)", [
    Instala el paquete binario precompilado:
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
    O compila desde el código fuente:
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    El módulo de NixOS de cada aplicación Remy'a ya incluye Core, así que solo necesitas esto para instalar Core por sí solo. Añade el lanzamiento a las entradas del `flake.nix` de tu sistema y su módulo a la lista `modules`:
    #nix-install("core")
    Luego reconstruye, usando tu propio nombre de host:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("Otros Linux (Archivo de lanzamiento)", [
    Descarga `remya_core-0.7.0-linux-x86_64.tar.zst` y `SHA256SUMS` desde #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[GitHub Releases]. Comprueba la descarga, descomprímela y ejecuta el instalador:
    #archive-install("core")
    Para instalar también el actualizador opcional del sistema:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core se inicia automáticamente con tu sesión. No hay nada más que configurar. El #link("/docs/core/automatic-brightness")[brillo automático] basado en sensor necesita `iio-sensor-proxy`. El brillo de monitores externos sigue necesitando `ddcutil`.

= Actualizar

Si instalaste desde el AUR, actualiza con tu asistente de AUR como de costumbre. Actualiza Core primero, antes que cualquier otra aplicación Remy'a.

En NixOS, cambia la versión en la URL del lanzamiento de tu `flake.nix` y reconstruye. Si usas varias aplicaciones Remy'a, actualízalas juntas para que compartan el mismo Core. El actualizador opcional del sistema es solo para Arch Linux.

#note[
  *¿Vienes del antiguo paquete todo-en-uno de Settings?* Tu configuración existente no se traslada automáticamente. Sigue #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[Mover configuración existente] para mover los archivos a mano.
]
