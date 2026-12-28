#import "/components.typ": *

#title[Usar Bar]

Bar aparece en cada monitor conectado, en el borde superior o inferior. Se ajusta automáticamente cuando conectas o desconectas un monitor o cambias su escala, y se oculta detrás de las ventanas en pantalla completa.

= Elementos de la barra

- *Espacios de trabajo*: muestra los espacios de trabajo activos y ocupados, las aplicaciones en ellos, la ventana enfocada y los espacios de trabajo que requieren atención. Haz scroll para cambiar de espacio de trabajo, usa el botón atrás para salir de un espacio de trabajo especial y haz clic derecho para abrir una vista general. Pasa el puntero sobre un espacio de trabajo para previsualizar sus ventanas y arrastra una ventana a otro espacio de trabajo.
- *Ventana actual y multimedia*: el título y la aplicación de la ventana enfocada, además de controles multimedia para lo que se esté reproduciendo. Los títulos largos pueden desplazarse.
- *Recursos del sistema*: uso en vivo de CPU, memoria, red y GPU, incluidas tarjetas NVIDIA.
- *Reloj y notificaciones*: hora y fecha (segundos opcionales, siguiendo los formatos compartidos de Remy'a) y un contador de notificaciones sin leer.
- *Temporizadores*: la siguiente cuenta atrás, alarma o el cronómetro.
- *Estante*: archivos, texto, imágenes y descargas nuevas. Arrastra elementos a la barra, o pega con #kbd("Ctrl") + #kbd("V") en el panel, incluida una imagen del portapapeles. La píldora se mantiene compacta cuando el estante está vacío.
- *Bandeja*: iconos y menús de aplicaciones que se ejecutan en segundo plano. Los menús se mantienen compactos y se desplazan cuando son largos. Las aplicaciones que rara vez necesitas pueden replegarse.
- *Clima*: icono del clima actual, temperatura o ambos, opcionalmente coloreado según las condiciones.
- *Batería y uso de IA*: estado de carga y anillos de uso para tus suscripciones de IA (requiere el paquete opcional `codexbar-cli`). Bar también encuentra `codexbar` fuera del PATH de la sesión, incluidos Homebrew y `~/.local/bin`. La píldora compacta muestra cuánto falta para que se reinicie la ventana más ajustada cuando la cuota es baja.

= Paneles

Pasa el puntero sobre un elemento de la barra (o haz clic en él, si eliges abrir al hacer clic en la configuración de Diseño) para abrir un panel detallado junto a él:

- *Monitor del sistema*: uso de CPU, GPU y memoria, y un gráfico de tráfico de red con tasa de actualización e intervalo de historial configurables.
- *Fecha y hora*: un reloj grande, números de semana, calendarios mensual y semanal, una agenda opcional de solo lectura de Google Calendar con enlaces a reuniones, y Google Tasks opcional (vistas *Trabajando en*, *Hoy*, *Próximas* y *Más tarde* donde puedes marcar o deshacer tareas, o abrir Google Tasks en el navegador para editarlas por completo). Las tareas que vencen después del rango próximo (3, 7 o 14 días) aparecen en *Más tarde*.
- *Tiempo*: cuentas atrás y alarmas (una duración o una hora del reloj), un cronómetro con vueltas y un temporizador fijado al escritorio.
- *Estante*: archivos, texto e imágenes pegadas preparados, con una vista previa junto a la lista. Pulsa #kbd("E") para editar el texto actual, o #kbd("L") para abrir la ubicación de un archivo. Las descargas nuevas pueden prepararse y luego salir una vez que se usan, o al cabo de un día. El código de un archivo de texto se resalta con el tema de código compartido.
- *Clima*: pronósticos por hora y de 7 días con ubicaciones guardadas, viento, precipitación y apariencia adaptada al tiempo. Los colores siguen los glifos de las condiciones; nublado y niebla conservan el tema de la aplicación. El gráfico por hora dibuja la precipitación detrás de la línea de temperatura.
- *Multimedia*: colores adaptados a la carátula del álbum, barra de búsqueda y deslizador de volumen.
- *Batería y energía*: nivel de carga, consumo eléctrico, salud de la batería y ciclos de carga, y cambio de perfil de energía. Los modos de energía muestran iconos; la etiqueta de rendimiento es *Perf*. El color sigue la carga, el ahorro de energía o la batería baja, y usa los mismos roles de color que la tarjeta del clima.
- *Uso de IA*: límites de sesión y semanales por proveedor, tiempo restante hasta su reinicio y gráficos de uso diario.

= Configuración rápida

Pulsa #kbd("Super") + #kbd("A") (después de #link("/docs/bar/install#set-up-keyboard-bindings")[configurar los atajos de teclado]) para abrir la barra lateral de Configuración rápida. Incluye red, Bluetooth, audio, luz nocturna, modo oscuro, No molestar, modo avión, ahorro de energía, silenciar micrófono, acciones de energía, interruptor para mantener la pantalla activa, accesos directos para capturas de pantalla, grabación de pantalla, el selector de color, la #link("/docs/screen-capture/ruler")[regla de pantalla], captura de texto y QR, y el historial del portapapeles de #link("/docs/launcher")[Launcher], y un teclado en pantalla (que también incluye los botones *Caracteres* y *Portapapeles* de Launcher). El mosaico de la regla de pantalla necesita Screen Capture 0.6.0 o posterior. El icono del deslizador de brillo activa o desactiva el brillo automático. El icono permanece inactivo cuando Core no tiene una fuente de luz utilizable.

#showcase("/showcase/bar/sidebar.svg", "Barra lateral de Configuración rápida con mosaicos de captura, incluida la regla de pantalla", caption: [Configuración rápida. El mosaico de la regla de pantalla abre Screen Capture cuando está instalado.])

= Modo de edición

Mantén cualquier píldora pulsada 250 ms, o pulsa *Editar mosaicos* en Configuración rápida, para editar la barra y Configuración rápida a la vez. Arrastra píldoras entre grupos, arrastra un grupo entero, elige qué grupo permanece centrado u oculta una píldora. La píldora de Configuración rápida no se puede ocultar. En el mismo modo, cambia el tamaño, reordena, añade o quita mosaicos de Configuración rápida. #kbd("Ctrl") + #kbd("Z") deshace y #kbd("Ctrl") + #kbd("Y") rehace mientras Configuración rápida tiene el foco. Las ediciones de mosaicos siguen siendo un borrador hasta *Listo* o #kbd("Escape"). Cerrar la barra lateral descarta las ediciones de mosaicos no guardadas.

= Volumen, brillo y notificaciones

- *Ventana emergente de volumen*: muestra cada cambio al pulsar las teclas de volumen, o arrastra el deslizador directamente con el ratón. Puedes amplificar el volumen hasta el 150%.
- *Ventana emergente de brillo*: funciona tanto con retroiluminación real de pantalla como con atenuación por software por salida, admite arrastre con el ratón y permanece visible sobre aplicaciones en pantalla completa. Los cambios de brillo automático actualizan el nivel sin mostrar esta ventana emergente.
- *Notificaciones*: tu historial se conserva entre reinicios en tarjetas agrupadas, las alertas pueden aparecer en el lado izquierdo o derecho de la pantalla, No molestar silencia las ventanas emergentes y Limpiar todo puede eliminar opcionalmente también las notificaciones críticas.
