#import "/components.typ": *

#title[Remy'a Bar]

Remy'a Bar es una barra de estado fluida para Hyprland. Se sitúa en el borde superior o inferior de cada monitor y reúne en un solo lugar tus espacios de trabajo, la ventana actual, multimedia, estadísticas del sistema, el clima, el reloj, las notificaciones y los iconos de la bandeja. Pasa el puntero o haz clic en un elemento para abrir un panel detallado; abre Configuración rápida para red, Bluetooth, sonido y más.

#warning[
  Bar está en *Beta*. Necesita que #link("/docs/core")[Remy'a Core] esté instalado, que se ejecuta discretamente en segundo plano y mantiene tu tema, cuenta de Google y configuración sincronizados con otras aplicaciones Remy'a.
]

#showcase("/showcase/bar/bar.svg", "Remy'a Bar a lo largo de la parte superior de la pantalla", caption: [Una cápsula en cada monitor, con espacios de trabajo, el reloj, el estado del sistema y Configuración rápida.])

= Aspectos destacados

- *Espacios de trabajo de un vistazo*: consulta qué espacios de trabajo están en uso, qué aplicaciones están abiertas en ellos y cuáles requieren tu atención. Pasa el puntero sobre un espacio de trabajo para previsualizar sus ventanas y arrastra una ventana a otro espacio de trabajo.
- *Controles multimedia* para lo que se esté reproduciendo, con colores de la carátula del álbum, barra de progreso y deslizador de volumen.
- *Estadísticas del sistema en vivo*: uso de CPU, memoria, red y GPU, con tasa de actualización configurable e historial en gráficos.
- *Clima*: condiciones actuales en la barra y un panel de pronóstico por hora o de 7 días con ubicaciones guardadas. El gráfico por hora dibuja la precipitación detrás de la línea de temperatura.
- *Reloj, Calendario y Tareas*: vistas de mes, semana y agenda con integración opcional de solo lectura con eventos de Google Calendar y Google Tasks. El reloj sigue los formatos de hora y fecha compartidos de Remy'a.
- *Temporizadores*: cuentas atrás, alarmas y un cronómetro, con el siguiente en la barra y un temporizador que puedes fijar al escritorio.
- *Estante*: archivos, texto, imágenes y descargas nuevas, preparados mediante arrastre, pegado o `remya_bar shelf add`. El pegado también acepta una imagen del portapapeles. Una vista previa se sitúa junto a la lista, incluido código resaltado e imágenes. Edita el texto preparado, o abre la ubicación de un archivo.
- *Barra lateral de Configuración rápida*: red, Bluetooth, audio, luz nocturna, modo oscuro, No molestar, modo avión, ahorro de energía, silenciar micrófono, acciones de energía, capturas, grabación, una regla de pantalla, brillo automático, accesos directos del portapapeles de Launcher y un teclado en pantalla.
- *Ventanas emergentes de volumen y brillo* con deslizadores arrastrables que siguen visibles incluso sobre aplicaciones en pantalla completa.
- *Historial de notificaciones* que se conserva entre reinicios, con alertas agrupadas, ubicación emergente a la izquierda o derecha, No molestar y horas de silencio.
- *Ubicación superior o inferior*, edición del diseño en la barra y un tema Material y un idioma de interfaz compartidos entre todas las aplicaciones Remy'a. Mantén pulsada una píldora o pulsa *Editar mosaicos* en Configuración rápida para reordenar píldoras y mosaicos.

#showcase-row(
  showcase("/showcase/bar/group-workspaces.svg", "Píldoras de espacios de trabajo que muestran vistas previas de las ventanas", caption: [Las píldoras de espacios de trabajo previsualizan las ventanas de cada espacio de trabajo.]),
  showcase("/showcase/bar/card-weather.svg", "Tarjeta del clima con un gráfico horario de temperatura y precipitación", caption: [La tarjeta del clima representa la temperatura y la precipitación por hora.]),
)

= Para quién es

Bar está diseñado para quienes usan Hyprland y buscan una barra pulida y lista para usar en lugar de montar una a base de scripts. Añades unos pocos atajos a tu configuración de Hyprland y todo lo demás se configura desde la propia ventana de configuración de Bar.

= Primeros pasos

+ #link("/docs/bar/install")[Instala Bar] (y Core), y #link("/docs/bar/install#set-up-keyboard-bindings")[configura los atajos de teclado] para Configuración rápida, volumen y brillo.
+ Lee #link("/docs/bar/using-bar")[Usar Bar] para hacer un recorrido y luego ajústalo en #link("/docs/bar/settings")[Configuración].
+ La #link("/docs/bar/benchmark")[evaluación] es la memoria y la CPU en reposo de este lanzamiento.
