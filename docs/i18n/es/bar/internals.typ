#import "/components.typ": *

#title[Configuración y detalles internos]

= Pila tecnológica

Bar está construido con Flutter (3.47.9) y Material Design 3 Expressive, junto con Rust (edición 2024) y `gtk-layer-shell`. Un único motor Flutter controla las barras por monitor, las tarjetas flotantes al pasar el puntero o hacer clic (`BarPopup`), las descripciones emergentes y la ventana de configuración independiente.

Cada barra reserva una capa exclusiva de 40 píxeles lógicos en su monitor GDK, en el borde `top` o `bottom`.

= Archivos y servicios

Al instalar:

- coloca el paquete bajo `$XDG_DATA_HOME/remya/remya_bar/`;
- añade `remya_bar` a `~/.local/bin`;
- registra el esquema de preferencias de Bar en Core en `$XDG_DATA_HOME/remya/apps/remya-bar.json` (las preferencias se leen a través de Core como `AppPreferences('remya-bar')`);
- activa la unidad de usuario `top.remya.bar.service` bajo `graphical-session.target`.

El historial de notificaciones se almacena en SQLite. El estado del estante es `$XDG_STATE_HOME/remya/bar/shelf.json`. Las imágenes pegadas viven en `shelf-images/` junto a él y se eliminan después de salir del estante y cuando deshacer ya no puede restaurarlas.

= Dependencias

- *Requeridas*: `gtk-layer-shell` (enlazado dinámicamente, LGPL), `wayland`, `libxkbcommon`, `sqlite`, `inter-font`, `noto-fonts-cjk`, `networkmanager`, `bluez` y Remy'a Core.
- *Opcionales*: `nvidia-utils` (`libnvidia-ml.so.1`, usado mediante NVML para métricas de GPU NVIDIA) y `codexbar-cli` (el binario `codexbar`, para los anillos de cuota de IA).

Otras integraciones: multimedia usa MPRIS; la bandeja es un host nativo StatusNotifierItem (SNI) y cliente DBusMenu; la atenuación por software usa `hyprsunset`; Google Calendar, Google Tasks y la sincronización de foto de perfil de Google usan la integración Google OAuth de Core; Configuración rápida puede alternar el brillo automático de Core desde el deslizador de brillo.

= Espacios de nombres de capa y CLI

El panel de notificaciones y la barra lateral usan los espacios de nombres de capa `top.remya.bar/notifications-panel` y `top.remya.bar/sidebar`; desactiva la animación `layersIn` de Hyprland sobre ellos (consulta #link("/docs/bar/install")[Instalar y actualizar]).

Para opciones de línea de comandos, IDs de páginas de configuración y señales D-Bus de atajos, consulta #link("/docs/bar/cli")[Línea de comandos]. Compilar desde el código fuente se explica en #link("/docs/bar/development")[Desarrollo].
