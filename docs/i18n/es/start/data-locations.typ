#import "/components.typ": *

#title[Ubicaciones de datos]

Remy'a sigue la estructura de directorios base XDG. Solo se respetan las variables XDG absolutas; un valor relativo recurre al valor predeterminado bajo `$HOME`.

#table(
  columns: 2,
  table.header([Propósito], [Ubicación predeterminada]),
  [Configuración del sistema], [`~/.config/remya/system/` (incluye `auto-brightness.toml` después de guardar el brillo automático por primera vez)],
  [Tema compartido, formatos de hora y fecha, fuentes, acento, cuenta de Google y configuración de IA], [`~/.config/remya/shared/`],
  [Preferencias de aplicaciones (gestionadas por Core)], [`~/.config/remya/<app>/settings.toml`],
  [Registros de preferencias de aplicaciones], [`~/.local/share/remya/apps/<id>.json`],
  [Estado del demonio y bases de datos SQLite], [`~/.local/state/remya/` (Core puede conservar un momento `auto-brightness-camera.json` mientras una medición de la cámara restaura la cámara)],
  [Caché (avatares, vistas previas, Calendar)], [`~/.cache/remya/`],
)

= Servicios residentes

Se ejecutan bajo la sesión de usuario de `systemd`, vinculados a `graphical-session.target`:

- `top.remya.core.service` — el demonio de Core, que también proporciona el servicio D-Bus de sesión `top.remya.Core1`.
- `top.remya.bar.service` — Remy'a Bar.
- `top.remya.launcher.apps.service`, `top.remya.launcher.clipboard.service`, y `top.remya.launcher.gui.service` — el índice de aplicaciones de Launcher, el historial del portapapeles en Wayland y el servicio de interfaz residente opcional.

Instala o actualiza Core antes que cualquier aplicación para que los esquemas compartidos y la interfaz `top.remya.Core1` sigan siendo compatibles. Consulta #link("/docs/core")[Core] para ver el modelo de configuración y la API completos.
