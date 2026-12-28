#import "/components.typ": *

#title[D-Bus y archivos]

= D-Bus

- *Interfaz*: `top.remya.Core1` en el bus de sesión, ruta de objeto `/top/remya/Core1`.
- *Activación*: `$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` inicia `remyad` bajo demanda.
- *systemd*: `$XDG_DATA_HOME/systemd/user/top.remya.core.service` está activado bajo `graphical-session.target`.
- *APIs de Google*: `GoogleCalendar(request)` y `GoogleTasks(request)` ejecutan solicitudes HTTPS acotadas para la cuenta conectada; los tokens OAuth, eventos de calendario y cargas útiles de tareas nunca se emiten en `Changed`.
- *Brillo automático*: `Get("auto-brightness")` y `Set` sobre `auto-brightness.enabled`, `.source`, `.interval`, `.output:<output>` y `.reset`. `.interval` es un número entero de minutos de 1 a 120. `Changed("auto-brightness", state)` publica las actualizaciones. Las observaciones de brillo de hardware incluyen `automatic` cuando la última escritura fue automática.
- *Idioma de la interfaz*: `Get("interface")` y `Set("interface.language")`. `Changed("interface")` publica las actualizaciones. El valor predeterminado es `system`.

= Archivos instalados

- `remyad`, `remya-core-update` y `remya` se instalan en `$XDG_DATA_HOME/remya/remya_core/`, con enlace simbólico en `~/.local/bin/remya`.
- La configuración reside bajo `$XDG_CONFIG_HOME/remya/` (consulta #link("/docs/core/settings-model")[Modelo de configuración]); los esquemas de aplicaciones bajo `$XDG_DATA_HOME/remya/apps/`.
- Las credenciales opcionales del cliente Google Desktop OAuth residen en `$XDG_CONFIG_HOME/remya/shared/google-oauth-client.json` (modo `0600`). Los tokens de actualización y los metadatos concedidos se almacenan en el depósito de claves Secret Service del usuario (`libsecret`).
- La caché, los datos y el estado residen bajo `$XDG_CACHE_HOME/remya/core/` (incluidos `google-avatar-*.png` y `google-calendar/`), `$XDG_DATA_HOME/remya/core/` (incluidos los temas de código descargados en `code-themes/`) y `$XDG_STATE_HOME/remya/core/`.
- El idioma de interfaz compartido se guarda en `$XDG_CONFIG_HOME/remya/shared/interface.toml` tras la primera escritura.
- El brillo automático guarda `auto-brightness.toml` bajo `$XDG_CONFIG_HOME/remya/system/`. Una medición de la cámara puede escribir un momento `auto-brightness-camera.json` bajo `$XDG_STATE_HOME/remya/core/` y lo elimina después de restaurar la cámara.

= Archivos de Hyprland

Core escribe únicamente estos archivos documentados bajo `$XDG_CONFIG_HOME/hypr/`, y se niega a modificar cualquiera que falle el análisis estricto:

- `remya-settings/*.lua`
- `monitors.lua`
- `hyprsunset.conf`
- `hypridle.conf`
- `hyprpaper.conf`

= Inclusión opcional del controlador de retroiluminación

Para paneles integrados verificados que siguen siendo visibles con brillo sin procesar en `1`, establece `REMYA_BACKLIGHT_RAW_ONE` en el entorno de `top.remya.core.service` con la ruta sysfs canónica del controlador (`readlink -f /sys/class/backlight/<controller>`). Otros controladores usan un mínimo conservador del 1% sin procesar.

= Actualizador del sistema

- *Instalaciones empaquetadas*: `/usr/lib/remya-core/remya-core-update`.
- *Instalaciones desde fuente* (`sudo python tool/install_system_updater.py`): `/usr/local/libexec/remya-core-update`, con una regla polkit por usuario.

#note[
  Core no realiza ninguna migración automática desde el paquete todo-en-uno de Settings anterior a la separación. Consulta #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[Mover configuración existente] para conocer las rutas exactas de los archivos.
]
