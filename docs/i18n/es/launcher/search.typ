#import "/components.typ": *

#title[Buscar y abrir]

Launcher se divide en *ámbitos*. Cambia entre ellos con #kbd("Ctrl") + un número, o empieza escribiendo con un carácter prefijo, para que tus manos nunca salgan de la fila principal del teclado. Las combinaciones de teclas de esta página son los valores predeterminados. Puedes cambiarlas en #link("/docs/launcher/settings")[Atajos], excepto #kbd("Alt") + #kbd("1")–#kbd("9"), los caracteres de prefijo, la completación con #kbd("Right") y #kbd("Tab") para motores web.

#table(
  columns: 3,
  table.header([Ámbito], [Atajo], [Prefijo]),
  [Todo (predeterminado)], [#kbd("Ctrl") + #kbd("1")], [—],
  [Aplicaciones], [#kbd("Ctrl") + #kbd("2")], [—],
  [Archivos], [#kbd("Ctrl") + #kbd("3")], [`/` o `~`],
  [Web], [#kbd("Ctrl") + #kbd("4")], [`?`],
  [#link("/docs/launcher/calculator")[Calculadora]], [#kbd("Ctrl") + #kbd("5")], [`=`],
  [#link("/docs/launcher/clipboard")[Portapapeles]], [#kbd("Ctrl") + #kbd("6")], [`;`],
  [Ventanas], [#kbd("Ctrl") + #kbd("7")], [`#`],
  [#link("/docs/launcher/emoji")[Caracteres (Emoji y símbolos)]], [#kbd("Ctrl") + #kbd("8")], [`:`],
)

Cambiar de ámbito con #kbd("Ctrl") + un número conserva lo que ya habías escrito. Un carácter prefijo sigue cambiando de ámbito y no permanece en el campo.

= Todo y Aplicaciones

El ámbito predeterminado *Todo* busca en las aplicaciones instaladas y también muestra cálculos rápidos, hasta 3 archivos coincidentes, hasta 3 resultados web y abre URLs que escribas directamente. *Aplicaciones* se centra en las aplicaciones instaladas; si ninguna aplicación coincide, sugiere paquetes que podrías instalar a partir de los metadatos locales de paquetes.

- #kbd("Enter") abre la aplicación.
- #kbd("Ctrl") + #kbd("Right") muestra las ventanas abiertas de la aplicación y acciones adicionales.
- Los cálculos rápidos y las URL que escribes directamente se quedan arriba. Los cálculos de fecha claros, como `3 days ago` o `today - (2 weeks + 3 days)`, también aparecen ahí. Una fecha suelta como `today` o `Mar 20` no.
- Haz clic derecho en un resultado para abrir sus acciones. El mismo menú está en las filas de Aplicaciones, Archivos, Web, Calculadora y Portapapeles.
- En la lista mezclada, las aplicaciones conservan sus propios iconos. Los archivos usan un cuadrado, las páginas web un círculo y los comandos una forma de galleta.

= Archivos

- Busca por nombre de archivo y pulsa #kbd("Right") para completar rutas.
- #kbd("Ctrl") + #kbd("G") busca dentro del contenido de los archivos.
- Acota los resultados con filtros como `ext:md` o `in:~/Documents`.
- Consulta una vista previa en vivo del archivo seleccionado, incluidas imágenes SVG y de mapa de bits, y pulsa #kbd("Ctrl") + #kbd("K") para ver acciones. Los iconos de archivos y carpetas provienen del conjunto de iconos Material compartido.
- Incluye opcionalmente archivos usados recientemente del historial propio de Launcher, la lista de archivos recientes de tu escritorio, `zoxide` o `memy`.

#showcase("/showcase/launcher/launcher-files.svg", "Ámbito de archivos con una vista previa junto a los resultados", caption: [La búsqueda de archivos muestra una vista previa junto al resultado, incluidas las imágenes.])

= Web

- Busca en tus marcadores e historial de Firefox y Chromium, con favicons conservados entre sesiones. Esto está desactivado hasta que elijas qué perfiles de navegador incluir en #link("/docs/launcher/settings")[Configuración].
- Abre sitios frecuentes con #kbd("Alt") + #kbd("1")–#kbd("6").
- Escribe una palabra clave de motor seguida de un espacio, como `gh ` para GitHub, `aw ` para ArchWiki o `yt ` para YouTube. Con un motor seleccionado, #kbd("Tab") cambia entre motores y #kbd("Backspace") elimina el marcador cuando la consulta está vacía.
- #kbd("Right") acepta el autocompletado de URL, #kbd("Enter") abre la URL escrita o la fila seleccionada y #kbd("Ctrl") + #kbd("Enter") busca en la web en su lugar.
- #kbd("Ctrl") + #kbd("K") ofrece acciones: abrir en una ventana privada, copiar la URL o un enlace Markdown, fijar u ocultar.

= Ventanas

Filtra las ventanas abiertas de Hyprland por título o aplicación.

- #kbd("Enter") enfoca la ventana.
- #kbd("Ctrl") + #kbd("Enter") la mueve a tu espacio de trabajo actual.
