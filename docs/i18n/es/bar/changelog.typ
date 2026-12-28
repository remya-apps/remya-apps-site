#import "/components.typ": *

#title[Registro de cambios]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- *Modo de edición*: mantén cualquier píldora pulsada 250 ms, o pulsa *Editar mosaicos* en Configuración rápida. Arrastra píldoras entre grupos, arrastra un grupo entero, elige qué grupo permanece centrado u oculta una píldora. La píldora de Configuración rápida no se puede ocultar. En el mismo modo, cambia el tamaño, reordena, añade o quita mosaicos de Configuración rápida. #kbd("Ctrl") + #kbd("Z") deshace y #kbd("Ctrl") + #kbd("Y") rehace mientras Configuración rápida tiene el foco. Las ediciones de mosaicos siguen siendo un borrador hasta *Listo* o #kbd("Escape"). Cerrar la barra lateral descarta las ediciones de mosaicos no guardadas.
- *Idioma*: la interfaz sigue el idioma compartido de Core (20 idiomas). *Configuración → Idioma* (`remya_bar --settings language`) se aplica a todas las aplicaciones Remy'a.
- *Tareas*: *Trabajando en*, *Hoy*, *Próximas* y *Más tarde*. Las tareas que vencen después del rango próximo (3, 7 o 14 días) aparecen en *Más tarde*.
- *Batería*: los modos de energía muestran iconos. La etiqueta de rendimiento es *Perf*. El color sigue la carga, el ahorro de energía o la batería baja, y usa los mismos roles de color que la tarjeta del clima.
- *Bandeja*: los menús se mantienen compactos y se desplazan cuando son largos.
- *Cuota de IA*: `codexbar` se encuentra fuera del PATH de la sesión, incluidos Homebrew y `~/.local/bin`.
- Requiere Core `v0.7.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[Notas de lanzamiento]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- *Estante*: pega una imagen del portapapeles con #kbd("Ctrl") + #kbd("V"). Edita el texto preparado en la vista previa y abre la ubicación de un archivo. Los botones de fila ya no esperan un doble clic.
- *Configuración rápida*: el icono del deslizador de brillo activa o desactiva el brillo automático. Los cambios automáticos no muestran la ventana emergente de brillo.
- *Clima*: los colores adaptados al tiempo siguen los glifos de las condiciones. Nublado y niebla conservan el tema de la aplicación.
- Requiere Core `v0.6.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[Notas de lanzamiento]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *Espacios de trabajo*: pasa el puntero sobre un espacio de trabajo para previsualizar sus ventanas y arrastra una ventana a otro espacio de trabajo.
- *Estante*: un estante vacío se mantiene compacto. Con elementos, una vista previa se sitúa junto a la lista, incluido código resaltado e imágenes.
- *Clima*: el gráfico por hora dibuja la precipitación detrás de la línea de temperatura.
- *Configuración rápida*: un mosaico de regla de pantalla abre la regla en #link("/docs/screen-capture")[Screen Capture] 0.6.0 o posterior.
- *Actualización*: si la configuración de Bar ya contiene una tabla `[actions]`, añade `ruler = ""` para que el mosaico de la regla de pantalla conserve su comando predeterminado.
- Requiere Core `v0.5.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[Notas de lanzamiento]

= v0.4.1 #release-date("2026-12-05") #badge("beta", "Beta")

- Se corrigieron los accesos de grabación de pantalla y de selector de color de Configuración rápida con Screen Capture v0.5.0.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[Notas de lanzamiento]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- *Temporizadores*: cuentas atrás, alarmas y un cronómetro, con una píldora y un panel de Tiempo y un temporizador que se puede fijar al escritorio.
- *Estante*: archivos, texto y descargas nuevas. Arrastra elementos a la barra, pega en el panel o usa `remya_bar shelf`.
- *Comandos*: `remya_bar timer`, `stopwatch` y `shelf` hablan con la barra que ya está en ejecución. No la inician.
- *Hora y fecha*: el reloj usa los formatos de hora y fecha compartidos de Remy'a.
- *Cuota de IA*: ya no hay un límite de tres proveedores fijados. Si no hay ninguno fijado, la barra muestra todos los proveedores monitorizados. La píldora compacta muestra la hora de reinicio de la ventana más ajustada cuando la cuota es baja.
- *Recursos*: el historial de uso de GPU se mantiene relleno mientras la tarjeta de Recursos está cerrada. Los widgets visibles se actualizan por su cuenta y las métricas del sistema solo se muestrean cuando algo en pantalla las necesita.
- Requiere Core `v0.4.0`. #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[Notas de lanzamiento]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- *Clima*: se añadió un elemento de clima en la barra y un panel de pronóstico con previsiones por hora y de 7 días, ubicaciones guardadas, ajustes de unidades y colores adaptados al tiempo.
- *Calendario y Tareas en la tarjeta del reloj*: se añadió integración de solo lectura con Google Calendar (vistas de mes, semana y agenda con enlaces a reuniones) y con Google Tasks (vistas *Trabajando en*, *Hoy* y *Próximas* con marcado y deshacer de tareas; la edición completa abre Google Tasks en el navegador).
- *Cuenta de Google*: se añadió inicio de sesión opcional con cuenta de Google y sincronización de foto de perfil en *Configuración → Cuenta*.
- *Configuración de Diseño*: se rediseñó la configuración de Diseño con disposición de píldoras fila por fila, vistas previas en vivo, activación por tarjeta al pasar el puntero o hacer clic y tasa de actualización e intervalo de historial gráfico configurables para la tarjeta del Sistema.
- *Notificaciones*: se rediseñaron el historial agrupado de notificaciones y las alertas de escritorio, se añadió la ubicación emergente a izquierda o derecha y se añadió una opción para eliminar notificaciones críticas con Limpiar todo.
- *OSD y atenuación*: se añadió el arrastre con ratón para los deslizadores emergentes de volumen y brillo, y se limitó la atenuación por software a la salida seleccionada.
- *Configuración rápida y teclado*: se añadieron modo oscuro, modo avión, ahorro de energía, silenciar micrófono y herramientas del portapapeles de #link("/docs/launcher")[Launcher] a Configuración rápida, y se añadieron los botones *Caracteres* y *Portapapeles* de Launcher al teclado en pantalla.
- *Cambio incompatible*: se reemplazó la preferencia `remya-bar.tasks` por `remya-bar.tasks-clock` al mover Tareas dentro de la tarjeta del reloj.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[Notas de lanzamiento]

= v0.2.1 #release-date("2026-11-18") #badge("beta", "Beta")

- Las ventanas emergentes de volumen, silencio y brillo ahora se muestran mientras una aplicación está en pantalla completa.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[Notas de lanzamiento]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Elige si la barra se sitúa arriba o abajo (*Configuración → Diseño*). Los paneles, menús, descripciones emergentes y avisos se invierten para coincidir, y los cambios de diseño se animan.
- Tema Material y foto de perfil compartidos, aplicados antes de que se abra la ventana de configuración.
- Las barras, los paneles y la configuración ahora se ejecutan juntos como una sola aplicación, y los gráficos de estadísticas del sistema conservan su historial cuando la barra se reconstruye.
- Mejor recuperación cuando se reconecta una pantalla.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[Notas de lanzamiento]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Primera beta, ahora construida sobre Remy'a Core `v0.1.0`, con una ventana de configuración independiente y ventanas emergentes que también reaccionan a eventos del sistema.
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[Notas de lanzamiento]

= Vistas previas de desarrollo

- *`v0.1.0-dev.20261111.0` (2026-11-11)*: historial de notificaciones conservado entre reinicios, elemento y panel de uso de IA, y recuperación tras desconectarse una pantalla o suspenderse el equipo. (#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[Notas de lanzamiento])
- *`v0.1.0-dev.20261109.0` (2026-11-09)*: primera vista previa con una barra en cada monitor, espacios de trabajo, multimedia, bandeja, reloj, estadísticas del sistema, batería, estadísticas de GPU NVIDIA y Configuración rápida. (#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[Notas de lanzamiento])
