#import "/components.typ": *

#title[Línea de comandos]

El ejecutable es `remya_bar`, instalado en `~/.local/bin`.

= Comandos y opciones

#table(
  columns: 2,
  table.header([Comando], [Comportamiento]),
  [`remya_bar`], [Inicia Remy'a Bar en todos los monitores conectados o activa la instancia que ya está en ejecución.],
  [`remya_bar --settings [page]`], [Abre la ventana de configuración independiente, saltando opcionalmente de forma directa a uno de los IDs de página indicados abajo.],
  [`remya_bar timer`], [Lista las cuentas atrás, o añade una con una duración (temporizador) o una hora del reloj (alarma). `pause`, `resume`, `cancel`, `snooze`, `pin` y `wait` controlan la barra en ejecución.],
  [`remya_bar stopwatch`], [Inicia, alterna, marca una vuelta o reinicia el cronómetro. Sin verbo, indica si está en marcha.],
  [`remya_bar shelf`], [Lista los archivos y el texto preparados. `add`, `copy`, `open`, `rm`, `clear`, `paste` y `show` gestionan el estante. `paste` prepara archivos, texto o una imagen del portapapeles.],
)

Los comandos de temporizador, cronómetro y estante hablan con la barra que ya está en ejecución. No la inician. Si Bar no está en ejecución, terminan con "Remy'a Bar is not running".

= IDs de páginas de configuración

#table(
  columns: 2,
  table.header([ID de página], [Página]),
  [`layout`], [Diseño],
  [`sidebar`], [Mosaicos de Configuración rápida y comandos personalizados opcionales],
  [`osd`], [Indicador en pantalla (incluye la gamma mínima de `hyprsunset`)],
  [`weather`], [Clima],
  [`calendar`], [Calendario],
  [`notifications`], [Notificaciones],
  [`ai-ring`], [Anillos de cuota de IA],
  [`tasks`], [Tareas],
  [`language`], [Idioma de interfaz compartido],
  [`material-theme`], [Tema Material compartido (sincronizado a través de Core)],
  [`account`], [Cuenta de Google y foto de perfil compartida],
  [`formats`], [Formatos de hora y fecha, compartidos con otras aplicaciones Remy'a],
)

= Señales de atajos en D-Bus

Bar escucha en el bus de sesión en la ruta de objeto `/top/remya/bar` las señales de la interfaz `top.remya.bar.Shortcuts`. Cada señal recibe la firma de instancia de Hyprland (`$HYPRLAND_INSTANCE_SIGNATURE`) como argumento:

#table(
  columns: 2,
  table.header([Señal], [Efecto]),
  [`ToggleSidebar`], [Alterna la barra lateral de Configuración rápida],
  [`VolumeUp` / `VolumeDown`], [Cambia el volumen y muestra el OSD],
  [`VolumeMute`], [Alterna el silencio y muestra el OSD],
  [`BrightnessUp` / `BrightnessDown`], [Cambia el brillo y muestra el OSD],
)

Ejemplo:

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

Consulta #link("/docs/bar/install")[Instalar y actualizar] para ver atajos de teclado de Hyprland listos para usar.
