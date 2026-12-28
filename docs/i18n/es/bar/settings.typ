#import "/components.typ": *

#title[Configuración]

Abre la ventana de configuración de Bar desde la acción *Configuración* en tu lanzador de aplicaciones o desde la barra lateral de Configuración rápida.

#table(
  columns: 2,
  table.header([Página], [Qué puedes cambiar]),
  [Diseño], [Ubicación superior o inferior, organizar elementos fila por fila con vistas previas en vivo, o editar el mismo diseño en la barra manteniendo pulsada una píldora o pulsando *Editar mosaicos* en Configuración rápida. Elige además si cada tarjeta se abre al pasar el puntero o al hacer clic, número de espacios de trabajo (1–10), qué estadísticas del sistema mostrar más tasa de actualización e intervalo de historial gráfico, desplazamiento de títulos multimedia, nombres de aplicación en las píldoras de ventana, aplicaciones de la bandeja que replegar, segundos en el reloj y vistas previas táctiles del teclado en pantalla.],
  [Barra lateral], [Qué mosaicos de Configuración rápida aparecen y un comando personalizado opcional para captura, grabación, selector de color, regla de pantalla, QR, texto, portapapeles y caracteres. Un comando vacío usa Screen Capture o Launcher instalados. Si este archivo de configuración ya tiene una tabla `[actions]` de antes de Bar 0.5.0, añade `ruler = ""` para que el mosaico de la regla conserve ese valor predeterminado.],
  [Indicador en pantalla], [Paso de volumen, amplificación máxima de volumen (100–150%), paso de brillo y gamma mínima de atenuación por software (10–90%).],
  [Clima], [Ubicación actual y guardadas, unidades de temperatura, viento y precipitación, estilo de píldora (icono, temperatura o ambos), apariencia según el clima o según el tema de la aplicación, pronóstico predeterminado (por hora o 7 días) e intervalo de actualización / actualización en segundo plano.],
  [Calendario], [Conexión opcional de solo lectura con Google Calendar, calendarios visibles, vista predeterminada (mes, semana o recordar la última), día de inicio de la semana, números de semana, segundos en el reloj de la tarjeta, rango de la agenda (7, 14 o 30 días), eventos rechazados y plegado de eventos finalizados.],
  [Notificaciones], [No molestar, duración de las ventanas emergentes, lado emergente (izquierda o derecha), sonidos de notificación, si Limpiar todo elimina notificaciones críticas, horas de silencio (una franja horaria y mientras una ventana esté en pantalla completa) y aplicaciones prioritarias que pueden seguir pasando, como llamadas.],
  [Anillos de cuota de IA], [Fijar y ordenar proveedores de IA monitorizados (si no hay ninguno fijado, la barra muestra todos los proveedores monitorizados que informan de uso), elegir cuota restante o usada, orden del anillo exterior (`5h` o `1w`) y el umbral de aviso de cuota baja.],
  [Formatos de hora y fecha], [Formato del reloj (12 horas, 24 horas o personalizado), fecha corta y el primer día de la semana. Las mismas opciones se aplican a todas las aplicaciones Remy'a.],
  [Tareas], [Conexión opcional con Google Tasks, listas de tareas visibles, rango próximo (3, 7 o 14 días), si mostrar tareas asignadas de solo lectura y la sección local *Trabajando en* (hasta 3 tareas). Las tareas que vencen después del rango próximo aparecen en *Más tarde*.],
  [Idioma], [El idioma de la interfaz, compartido con todas las aplicaciones Remy'a. Bar sigue el idioma compartido de Core (20 idiomas).],
  [Tema Material], [El tema Material, compartido con todas las aplicaciones Remy'a.],
  [Cuenta], [Conectar o desconectar una cuenta de Google opcional, sincronizar tu foto de perfil de Google o elegir una imagen local, compartido con todas las aplicaciones Remy'a.],
)

Los cambios de tema, idioma y foto de perfil se aplican a todas las aplicaciones Remy'a a la vez.
