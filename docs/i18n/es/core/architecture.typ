#import "/components.typ": *

#title[Arquitectura]

Core es el backend compartido para todas las aplicaciones Remy'a en Hyprland (Rust 2024, D-Bus, CLI en Dart). Cada aplicación habla directamente con la API D-Bus de sesión versionada `top.remya.Core1` en `/top/remya/Core1` en lugar de depender de otra aplicación gráfica. Esto mantiene desacopladas a Bar, Screen Capture, Launcher y Settings.

#warning[
  Core está en Beta. Las interfaces y claves de configuración pueden cambiar entre lanzamientos.
]

= Componentes

- *`remyad`*: el demonio residente en Rust (sin Flutter). Iniciado por `top.remya.core.service` bajo `graphical-session.target`, o bajo demanda mediante activación D-Bus (`top.remya.Core1.service`).
- *`remya`*: la interfaz de línea de comandos, compilada desde Dart, con paridad completa de operaciones respecto a `top.remya.Core1`. Consulta la #link("/docs/core/cli")[referencia de CLI].
- *`remya-core-update`*: un actualizador root dedicado (`upgrade [--include-held]`). Ejecuta un único `pacman -Syu` fijo mediante `pkexec` y no expone comandos arbitrarios ni instalación de paquetes.
- *Paquetes cliente*: `packages/remya_client`, un cliente D-Bus en Dart puro; `packages/remya_ui`, el controlador de tema Material compartido, activos de identidad, controles de cuenta y avatar, vistas previas de archivos e imágenes, y los controles de configuración compartidos; y `packages/remya_file_icons`, los iconos Material compartidos de archivos y carpetas.
- *Brillo automático*: `remyad` puede ajustar el brillo del hardware a partir de un sensor de luz, una estimación de luz diurna o una cámara que selecciones. Empieza desactivado.

Core también persiste el tema Material compartido. Consulta #link("/docs/core/settings-model")[Modelo de configuración] para ver cómo se guardan los ajustes y #link("/docs/core/dbus-and-files")[D-Bus y archivos] para las rutas.
