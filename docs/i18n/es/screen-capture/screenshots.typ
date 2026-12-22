#import "/components.typ": *

#title[Capturas y edición]

= Hacer una captura de pantalla

Pulsa tu atajo de captura de pantalla. La pantalla se congela de inmediato, así que los menús abiertos y los efectos al pasar el puntero permanecen exactamente como estaban. Después elige qué capturar:

- *Región*: arrastra con el botón izquierdo para seleccionar cualquier área (permanece limitada a la pantalla inicial) o haz clic para capturar la pantalla completa. Junto a la lupa de color aparecen sugerencias de puntero.
- *Ventana*: elige una sola ventana. Un clic la copia y #kbd("Enter") la abre en el editor.
- *Texto*: arrastrar copia el texto reconocido. Un clic lee la ventana bajo el puntero, o toda la pantalla si no hay ventana. Mantén #kbd("Shift") para ajustar la selección y luego elige *Extraer texto*.
- *Código QR*: arrastrar escanea de inmediato. Un clic escanea la ventana. El texto decodificado se copia, y un único enlace `http` o `https` ofrece *Abrir*. Mantén #kbd("Shift") y luego *Escanear QR* para ajustar primero.
- *Desplazamiento*: selecciona una región y luego elige *Desplazamiento*. Screen Capture puede desplazar la página por ti, o puedes desplazarla a mano, y une las partes en una sola imagen larga.

Pulsa #kbd("Tab") para rotar entre Región, Ventana, Texto y Código QR. Después de arrastrar una región con el botón izquierdo, elige *Copiar* (#kbd("Ctrl") + #kbd("C")), *Editar* (#kbd("Enter")) o *Desplazamiento*.

`remya_screen_capture screen` captura la pantalla bajo el puntero y abre la barra de resultado (copiar, guardar o editar) sin la superposición.

Para ajustar con precisión una selección, mantén #kbd("Shift") mientras arrastras para conservar la relación de aspecto, o mueve sus bordes 1 píxel con las teclas de flecha, o 10 píxeles con #kbd("Shift") + teclas de flecha.

= Captura con desplazamiento

Después de elegir *Desplazamiento*, el panel empieza en modo automático. La superposición deja el puntero fuera de la captura. Haz clic en la selección para elegir dónde gira la rueda. Si mueves o usas el puntero, el desplazamiento automático se pausa hasta que te detienes.

Elige *Desplazar a mano*, o pulsa #kbd("M"), para desplazar la página tú mismo. Desplázate hacia abajo en la selección. Si te pasas, desplázate un poco hacia atrás hasta que el contenido vuelva a alinearse. Pulsa #kbd("M") de nuevo para volver al desplazamiento automático.

Pulsa #kbd("Enter") o elige *Listo* para conservar la imagen. #kbd("Esc") vuelve atrás.

= Anotar y recortar

Tras capturar, la imagen se abre en el editor integrado. Dibuja anotaciones, recorta y luego copia el resultado al portapapeles o guárdalo en tu carpeta Imágenes. El nombre guardado sigue el patrón de #link("/docs/screen-capture/settings#screenshots")[Configuración] (el predeterminado es `Screenshot_{date}_{time}`). El control de color puede muestrear un píxel de la captura, con una lupa y HEX, RGB, HSL u OKLCH. Las anotaciones de texto eligen una fuente de una lista que dibuja cada familia con su propio tipo de letra. Los focos atenúan el resto de la imagen alrededor de una forma, y los rectángulos redondeados se unen a la herramienta de rectángulo.

#table(
  columns: 2,
  table.header([Atajo], [Acción]),
  [#kbd("Ctrl") + #kbd("Z") / #kbd("Ctrl") + #kbd("Y")], [Deshacer / rehacer una anotación o recorte.],
  [#kbd("Ctrl") + #kbd("C") / #kbd("Ctrl") + #kbd("S")], [Copiar la imagen / guardarla en Imágenes.],
  [#kbd("Ctrl") + #kbd("D")], [Duplicar la selección.],
  [#kbd("[") / #kbd("]")], [Reducir / aumentar el grosor del pincel o trazo.],
  [#kbd("Ctrl") + #kbd("+") / #kbd("-") / #kbd("0") / #kbd("1")], [Acercar, alejar, ajustar a la ventana o mostrar al 100%.],
  [#kbd("Space") + arrastrar], [Desplazarse por una imagen ampliada.],
  [#kbd("Enter") / #kbd("Delete")], [Aplicar el recorte / eliminar la anotación seleccionada.],
  [#kbd("Esc")], [Cancelar la herramienta actual o cerrar el editor.],
)
