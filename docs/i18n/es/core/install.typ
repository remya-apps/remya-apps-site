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
  tab("Otros Linux (Archivo de lanzamiento)", [
    Descarga `remya_core-0.4.0-linux-x86_64.tar.zst` y `SHA256SUMS` desde #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[GitHub Releases]. Comprueba la descarga, descomprímela y ejecuta el instalador:
    #archive-install("core")
    Para instalar también el actualizador opcional del sistema:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core se inicia automáticamente con tu sesión. No hay nada más que configurar.

= Actualizar

Si instalaste desde el AUR, actualiza con tu asistente de AUR como de costumbre. Actualiza Core primero, antes que cualquier otra aplicación Remy'a.

#note[
  *¿Vienes del antiguo paquete todo-en-uno de Settings?* Tu configuración existente no se traslada automáticamente. Sigue #link("https://github.com/remya-apps/remya-core/blob/v0.4.0/docs/xdg-layout.md#moving-existing-configuration")[Mover configuración existente] para mover los archivos a mano.
]
