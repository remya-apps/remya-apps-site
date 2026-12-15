#import "/components.typ": *

#title[Instalar]

Todas las aplicaciones se instalan desde el Arch User Repository (AUR) en Arch Linux, desde un flake en NixOS o desde un archivo de lanzamiento en otras distribuciones Linux. Core se instala automáticamente junto con cada aplicación: instálalo o actualízalo primero para que las aplicaciones sigan siendo compatibles.

= Versiones actuales

#release-table()

= Comandos de instalación

#tabs(
  tab("Arch Linux (AUR)", [
    Instala Core, Bar, Screen Capture y Launcher como paquetes binarios precompilados:
    #raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin remya-launcher-bin", block: true, lang: "fish")
    O compila los mismos lanzamientos beta desde el código fuente:
    #raw("paru -S remya-core remya-bar remya-screen-capture remya-launcher", block: true, lang: "fish")
    Para probar la vista previa de desarrollo más reciente de Settings junto con Core:
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
    Si instalas Launcher, activa su índice de aplicaciones en segundo plano e historial del portapapeles con:
    #raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Cada lanzamiento incluye un módulo de NixOS para `x86_64`. Añade las aplicaciones que quieras al `flake.nix` de tu sistema. Cada módulo ya incluye el Core correspondiente:
    #nix-install("bar", "screen-capture", "launcher")
    Luego reconstruye, usando tu propio nombre de host:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    Los servicios en segundo plano se inician con tu próxima sesión gráfica. Para actualizar, cambia la versión en todas las URL de Remy'a a la vez, para que las aplicaciones sigan compartiendo un único Core, y reconstruye. Settings es una vista previa de desarrollo con #link("/docs/settings/install")[sus propios pasos de NixOS].
  ]),
  tab("Otros Linux (Archivo de lanzamiento)", [
    Descarga primero el archivo `.tar.zst` y su `SHA256SUMS` para Core, y luego para cada aplicación, desde los enlaces de la tabla anterior. Comprueba e instala cada uno:
    #archive-install("core")
    Necesitas `tar`, `zstd` y `python`. Si instalas Core de esta forma y quieres también el asistente de actualización del sistema, ejecuta además `sudo python tool/install_system_updater.py` desde la misma carpeta.
  ]),
)

#tip[
  Los paquetes de AUR de Core (`remya-core` y `remya-core-bin`) ya incluyen el asistente de actualización del sistema. Algunas aplicaciones necesitan paquetes adicionales, como `gpu-screen-recorder`, `ffmpeg`, `mpv` o `ripgrep`; la página de instalación de cada aplicación los enumera.
]

= Servicios en segundo plano

Algunas partes de la suite siguen ejecutándose en segundo plano tras iniciar sesión para que las aplicaciones se abran rápido y se mantengan sincronizadas:

- *Core* — siempre activo; comparte tu tema, cuenta y configuración con todas las aplicaciones.
- *Bar* — la propia barra se ejecuta como un servicio en segundo plano.
- *Launcher* — asistentes opcionales mantienen lista la lista de aplicaciones y el historial del portapapeles (activados con el comando de la pestaña *Arch Linux (AUR)*, o automáticamente en NixOS), además de un servicio de interfaz residente opcional para un arranque más rápido.
- *Screen Capture* — un modo residente opcional (`--background`) mantiene la aplicación lista en segundo plano.

Se inician con tu sesión gráfica, por lo que tu sistema necesita una sesión de usuario normal de `systemd` (la predeterminada en Arch Linux y NixOS).

= Configurar atajos de teclado

Los atajos de teclado en Hyprland para Bar, Screen Capture, Launcher y Settings se configuran como paso final en la guía de instalación de cada aplicación:

- #link("/docs/bar/install")[Instalación y atajos de Bar]
- #link("/docs/screen-capture/install")[Instalación y atajos de Screen Capture]
- #link("/docs/launcher/install")[Instalación y atajos de Launcher]
- #link("/docs/settings/install")[Instalación y atajos de Settings]

= Páginas de instalación por aplicación

- #link("/docs/core/install")[Core]
- #link("/docs/bar/install")[Bar]
- #link("/docs/screen-capture/install")[Screen Capture]
- #link("/docs/launcher/install")[Launcher]
- #link("/docs/settings/install")[Settings]
