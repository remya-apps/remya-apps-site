#import "/components.typ": *

#title[Notas de lanzamiento]

Historial de lanzamientos de toda la suite, del más reciente al más antiguo. Cada aplicación también tiene su propio registro de cambios: #link("/docs/core/changelog")[Core], #link("/docs/bar/changelog")[Bar], #link("/docs/screen-capture/changelog")[Screen Capture], #link("/docs/launcher/changelog")[Launcher], #link("/docs/settings/changelog")[Settings].

= 2026-12-28

== Remy'a Screen Capture v0.8.0 #badge("beta", "Beta")

- La interfaz sigue el idioma compartido de Remy'a. La captura, la grabación y el selector de color funcionan como en la v0.7.1.
- Requiere Core `v0.7.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Launcher v0.5.0 #badge("beta", "Beta")

- Personaliza los atajos de escritorio que abren Launcher, el historial del portapapeles y caracteres, y los atajos usados dentro de Launcher.
- La interfaz sigue el idioma compartido de Remy'a.
- Requiere Core `v0.7.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Bar v0.7.0 #badge("beta", "Beta")

- Mantén pulsada una píldora para editar la barra y Configuración rápida a la vez. Arrastra píldoras y grupos, elige el grupo centrado y deshaz o rehaz esas ediciones.
- La interfaz sigue el idioma compartido de Remy'a. Las tareas que vencen después del rango próximo permanecen en una sección Más tarde.
- Requiere Core `v0.7.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Core v0.7.0 #badge("beta", "Beta")

- Las aplicaciones Remy'a comparten un idioma de interfaz. Siguen el idioma del sistema hasta que eliges otro.
- Un atajo puede ejecutarse al soltar la tecla, incluida la tecla Super izquierda o derecha por sí sola.
- El brillo automático con cámara puede medir cada 1 a 120 minutos. Una cámara cubierta pausa esas lecturas, y una habitación oscura se atenúa de inmediato.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[Notas de lanzamiento], #link("/docs/core")[Documentación de Core]

= 2026-12-26

== Remy'a Screen Capture v0.7.1 #badge("beta", "Beta")

- Las superposiciones de captura en varias pantallas se abren mucho más rápido.
- El inicio rápido ignora los cambios de disposición de pantallas mientras está en reposo, así que la siguiente captura sigue empezando.
- Requiere Core `v0.6.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

= 2026-12-22

== Remy'a Screen Capture v0.7.0 #badge("beta", "Beta")

- La captura con desplazamiento puede desplazarse a mano. El desplazamiento automático deja el puntero fuera de la captura y se pausa mientras usas el puntero.
- La superposición de región se abre más rápido, y el inicio rápido usa menos memoria en reposo.
- Requiere Core `v0.6.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Launcher v0.4.0 #badge("beta", "Beta")

- Fechas agrupadas y en lenguaje natural, tipos de cambio que se actualizan cuando faltan o están desfasados, una consulta de búsqueda que se mantiene al cambiar de ámbito, y símbolos encontrados por nombres cotidianos y de LaTeX.
- Requiere Core `v0.6.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Bar v0.6.0 #badge("beta", "Beta")

- Pega una imagen del portapapeles en el estante, edita el texto preparado y abre la ubicación de un archivo. El deslizador de brillo de Configuración rápida puede activar o desactivar el brillo automático.
- Los colores adaptados al clima siguen los glifos de las condiciones. Nublado y niebla conservan el tema de la aplicación.
- Requiere Core `v0.6.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Core v0.6.0 #badge("beta", "Beta")

- El brillo automático puede seguir la luz en cada pantalla compatible. Está desactivado hasta que lo actives.
- Es menos probable que las actualizaciones de tema y apariencia queden bloqueadas.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[Notas de lanzamiento], #link("/docs/core")[Documentación de Core]

= 2026-12-16

== Remy'a Screen Capture v0.6.0 #badge("beta", "Beta")

- Mide distancias y áreas con la regla de pantalla. Elige un micrófono antes de grabar, nombra los archivos de captura a partir de un patrón y anota con focos y rectángulos redondeados.
- La configuración no válida se informa antes de que empiece la captura.
- Requiere Core `v0.5.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Launcher v0.3.0 #badge("beta", "Beta")

- Aritmética de fechas, un tipo de cálculo que puedes fijar y un historial de la calculadora que permanece fijado. Los resultados de archivos usan iconos compartidos y vistas previas de SVG e imágenes de mapa de bits.
- Requiere Core `v0.5.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Bar v0.5.0 #badge("beta", "Beta")

- Previsualiza las ventanas desde la píldora de un espacio de trabajo y arrástralas a otro espacio de trabajo. El estante muestra una vista previa del archivo, y el pronóstico por hora representa la precipitación junto con la temperatura.
- Un mosaico de Configuración rápida abre la regla de pantalla cuando Screen Capture 0.6.0 está instalado. Si la configuración de Bar ya contiene una tabla `[actions]`, añade `ruler = ""`.
- Requiere Core `v0.5.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Core v0.5.0 #badge("beta", "Beta")

- Las instantáneas gestionadas siguen un cambio del sistema verificado sin volver a escribirlo en el escritorio. Las confirmaciones pendientes y las escrituras fallidas se mantienen.
- Temas de código compartidos, iconos de archivo Material y vistas previas de imágenes. Los registros de aplicaciones modificados se aplican en la siguiente solicitud.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[Notas de lanzamiento], #link("/docs/core")[Documentación de Core]

= 2026-12-14

== Remy'a Settings v0.1.0-dev.20261214.0 #badge("dev", "Dev")

- Temas de código compartidos para claro y oscuro, y un aviso más sencillo cuando la configuración guardada no coincide con el sistema.
- Requiere Core `v0.5.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[Notas de lanzamiento], #link("/docs/settings")[Documentación de Settings]

= 2026-12-05

== Remy'a Bar v0.4.1 #badge("beta", "Beta")

- Se corrigieron los accesos de grabación de pantalla y de selector de color de Configuración rápida con Screen Capture v0.5.0.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Screen Capture v0.5.0 #badge("beta", "Beta")

- Modos de captura de texto y QR, una captura directa de la pantalla bajo el puntero y muestreo de color dentro del editor de anotaciones.
- *Cambio incompatible:* `--record` y `--color-picker` ahora son los subcomandos `record` y `color`. Actualiza los scripts y los atajos de teclado de Hyprland. `--settings` y `--background` siguen igual.
- Requiere Core `v0.4.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Launcher v0.2.0 #badge("beta", "Beta")

- Las aplicaciones, los archivos, los marcadores y el historial del navegador comparten una clasificación. Haz clic derecho en un resultado para ver sus acciones. Los símbolos usan la misma búsqueda que los emojis.
- Requiere Core `v0.4.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Bar v0.4.0 #badge("beta", "Beta")

- Temporizadores, alarmas y un cronómetro, además de un estante para archivos, texto y descargas nuevas.
- Comandos para la barra en ejecución (`timer`, `stopwatch`, `shelf`), formatos de hora y fecha compartidos y sin límite de proveedores de IA fijados.
- Requiere Core `v0.4.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Settings v0.1.0-dev.20261204.0 #badge("dev", "Dev")

- Páginas de passkeys y de quiosco, preferencias compartidas de fuentes y de hora, y navegación por teclado en la búsqueda y entre páginas.
- Perfiles y puertos de dispositivos de sonido, reglas de versión de AppImage y secciones de pantalla más claras.
- Requiere Core `v0.4.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[Notas de lanzamiento], #link("/docs/settings")[Documentación de Settings]

== Remy'a Core v0.4.0 #badge("beta", "Beta")

- Fuentes y formatos de hora compartidos, búsqueda de configuración ordenada por relevancia, passkeys de llaves de seguridad USB y sesiones de quiosco de una sola aplicación.
- El servicio en segundo plano usa menos memoria tras una recarga.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[Notas de lanzamiento], #link("/docs/core")[Documentación de Core]

= 2026-11-28

== Remy'a Screen Capture v0.4.2 #badge("beta", "Beta")

- Un cambio de disposición de pantallas, o cerrar una selección, libera el bloqueo de captura para que la siguiente captura pueda empezar.
- Requiere Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

= 2026-11-27

== Remy'a Launcher v0.1.1 #badge("beta", "Beta")

- En modo residente, la primera tecla tras volver a abrir Launcher ya no se pierde.
- Requiere Core `v0.3.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Screen Capture v0.4.1 #badge("beta", "Beta")

- En modo residente, el atajo de captura podía mostrar la selección anterior y sus botones de acción.
- Requiere Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Screen Capture v0.4.0 #badge("beta", "Beta")

- Arranque residente opcional (`--background`) y una nueva página de configuración de *Inicio*.
- Vistas previas multipantalla más nítidas, un modo dedicado de selector de color, arrastre de región limitado a la pantalla con sugerencias de puntero junto a la lupa, acciones rápidas de *Copiar* / *Editar* / *Escanear QR* tras seleccionar y un asa acoplada para la barra de grabación.
- Requiere Core `v0.3.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Launcher v0.1.0 #badge("beta", "Beta")

- Pasó de Dev a Beta, con paquetes AUR precompilados y desde fuente (`remya-launcher-bin`, `remya-launcher`).
- Arranque residente configurable (`top.remya.launcher.gui.service`), modo directo de Caracteres (`--characters`), cálculos químicos de masa molar y concentración, favicons persistentes en el historial web y controles de configuración MD3E unificados.
- Requiere Core `v0.3.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Bar v0.3.0 #badge("beta", "Beta")

- Píldora del clima y panel de pronóstico, Google Calendar y Google Tasks de solo lectura dentro de la tarjeta del reloj, y sincronización opcional de cuenta y avatar de Google.
- Configuración de Diseño rediseñada por filas, opciones de actualización/historial en la tarjeta del Sistema, notificaciones agrupadas rediseñadas con elección del lado de alerta y acción para limpiar las críticas, deslizadores OSD de volumen/brillo arrastrables con atenuación por salida, y atajos de Configuración rápida / teclado en pantalla hacia Launcher.
- Requiere Core `v0.3.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Settings v0.1.0-dev.20261126.0 #badge("dev", "Dev")

- Adoptó controles de elección MD3E unificados de `remya_ui`, sincronizó las dependencias de vista previa de cámara con Core `v0.3.0` y añadió soporte de shell de desarrollo en NixOS.
- Requiere Core `v0.3.0`. #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[Notas de lanzamiento], #link("/docs/settings")[Documentación de Settings]

== Remy'a Core v0.3.0 #badge("beta", "Beta")

- Autorización compartida de cuenta de Google almacenada en el depósito de claves del sistema, sincronización de avatar de Google y soporte de solo lectura para Google Calendar y Google Tasks en el demonio, la API D-Bus y la CLI.
- Atenuación de pantalla por salida con mínimos de brillo seguros y controles de elección MD3E unificados en `remya_ui`.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[Notas de lanzamiento], #link("/docs/core")[Documentación de Core]

= 2026-11-18

== Remy'a Bar v0.2.1 #badge("beta", "Beta")

- Los indicadores de volumen, silencio y brillo ahora se muestran mientras una aplicación está en pantalla completa.
- Requiere Core `v0.2.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Screen Capture v0.3.0 #badge("beta", "Beta")

- El tema Material compartido ahora se aplica antes de que se abran las ventanas de captura, editor y configuración.
- Edición de imágenes más fluida, avance cuadro a cuadro y recorte en el editor de vídeo, interruptores de audio en los controles de grabación, arrastre de barra más rápido y límites de tiempo para que un paso de captura bloqueado no cuelgue la aplicación.
- Requiere Core `v0.2.0`. #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Launcher v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- Primer lanzamiento de desarrollo versionado: aplicaciones, búsqueda de archivos (por nombre y contenido, con vistas previas y acciones), búsqueda web con marcadores e historial del navegador opcionales, selector de ventanas, calculadora, emojis sin conexión (Emoji 18) y símbolos, e historial del portapapeles.
- Requiere Core `v0.2.0`. #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Bar v0.2.0 #badge("beta", "Beta")

- La barra ahora puede colocarse arriba o abajo de la pantalla (*Configuración de Bar → Diseño*), con cambios de diseño animados.
- Tema Material compartido y edición de foto de perfil, indicadores animados de volumen y brillo, y recuperación cuando se reconecta una pantalla.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Settings v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- Tema Material compartido y edición de foto de perfil, elección de qué pantalla controla una pantalla táctil y una vista de solo lectura del estado de cifrado de disco.
- Actualización más fiable de los valores del sistema en vivo y de los iconos de aplicaciones.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[Notas de lanzamiento], #link("/docs/settings")[Documentación de Settings]

== Remy'a Core v0.2.0 #badge("beta", "Beta")

- Tema Material compartido y foto de perfil para todas las aplicaciones, asignación de pantalla táctil a monitor, estado de cifrado de disco de solo lectura, límites de tiempo en solicitudes de credenciales y reconexión automática para las aplicaciones.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[Notas de lanzamiento], #link("/docs/core")[Documentación de Core]

= 2026-11-14

== Remy'a Screen Capture v0.2.0 #badge("beta", "Beta")

- Una ventana de configuración dedicada, y ahora la pantalla se congela mientras se abre la superposición de captura.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[Notas de lanzamiento]

== Remy'a Bar v0.1.0 #badge("beta", "Beta")

- Primera beta, ahora construida sobre Core, con su propia ventana de configuración e indicadores en pantalla para eventos del sistema.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[Notas de lanzamiento]

== Remy'a Settings v0.1.0-dev.20261114.0 #badge("dev", "Dev")

- Reconstruida sobre Core: Settings es ahora una ventana ligera que puedes cerrar en cualquier momento y enumera tus aplicaciones Remy'a instaladas.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[Notas de lanzamiento]

== Remy'a Core v0.1.0 #badge("beta", "Beta")

- Primera beta del servicio compartido en segundo plano, con la herramienta de línea de comandos `remya` y un asistente de actualización del sistema.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[Notas de lanzamiento]

= 2026-11-13

== Remy'a Screen Capture v0.1.0 #badge("beta", "Beta")

- Primera beta: capturas de región, ventana y desplazamiento, editor de anotaciones, grabación de pantalla con dibujo en vivo, recortador y exportación de vídeo, y selector de color.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[Notas de lanzamiento]

== Remy'a Settings v0.1.0-dev.20261113.0 #badge("dev", "Dev")

- Gestión de impresoras, reglas de ventana y variables de sesión de Hyprland, ubicación de indicadores en pantalla y configuración del portapapeles de Launcher.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[Notas de lanzamiento]

= 2026-11-11

== Remy'a Bar v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- Historial de notificaciones que sobrevive a reinicios, anillos y tarjeta de uso de IA de CodexBar, y recuperación tras cambios de pantalla o suspensión.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[Notas de lanzamiento]

== Remy'a Settings v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- Página de IA rediseñada, más controles de escritorio, apariencia e idioma, e instalación más segura de paquetes de temas.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[Notas de lanzamiento]

= 2026-11-09

== Remy'a Bar v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- Primera vista previa de desarrollo: una barra en cada monitor con espacios de trabajo, multimedia, bandeja, reloj, tarjetas de energía y recursos, estadísticas de GPU NVIDIA y Configuración rápida.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[Notas de lanzamiento]

== Remy'a Settings v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- Primera vista previa de desarrollo que cubre pantallas, fondo, energía, dispositivos de entrada, temas y multitarea.
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[Notas de lanzamiento]
