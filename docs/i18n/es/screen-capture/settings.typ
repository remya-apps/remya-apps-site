#import "/components.typ": *

#title[Configuración]

Abre la configuración de Screen Capture desde la acción *Configuración* de su entrada de aplicación, o ejecuta:

#raw("remya_screen_capture --settings", block: true, lang: "fish")

#html.elem("h2", attrs: (id: "screenshots"))[Capturas de pantalla]

El nombre de archivo que se usa cuando se guarda una captura. El predeterminado es `Screenshot_{date}_{time}`. Un nombre también puede usar `{year}`, `{month}`, `{day}`, `{hour}`, `{minute}`, `{second}`, `{width}` y `{height}`. No puede contener `/` y puede tener como máximo 200 caracteres.

= Grabación

Si el audio del sistema, el micrófono y el cursor del ratón se graban de forma predeterminada. El propio micrófono se elige en la barra de preparación de la grabación.

= Selector de color

- *Después de elegir*: copiar y abrir, solo copiar o solo abrir.
- *Formatos*: el formato predeterminado, por qué formatos puedes rotar y salida en mayúsculas.
- *Historial*: cuántos colores elegidos conservar (0–128).

= Reconocimiento de texto

- *Después del reconocimiento*: copiar y mostrar el resultado, solo copiar o abrir el panel sin copiar.
- *Disposición del texto*: Auto, Líneas, Párrafo o Código. Auto usa Código para texto monoespaciado y Líneas en los demás casos.
- *Restaurar símbolos de código*: en la disposición Código, vuelve a convertir ligaduras y puntuación de ancho completo en ASCII.
- *Modelo*: Fast, Balanced (predeterminado) o Accurate. Los modelos se descargan cuando hacen falta.
- *Origen de descarga*: Hugging Face o ModelScope. Si no se puede alcanzar un origen, se usa el otro.

= Inicio

Elige entre *Inicio rápido* (predeterminado) y *Bajo demanda*. Inicio rápido mantiene Screen Capture listo en segundo plano para que las superposiciones de captura se abran al instante.

= Idioma

El idioma de la interfaz se comparte con tus otras aplicaciones Remy'a mediante #link("/docs/core")[Remy'a Core]. Elige entre 20 idiomas o conserva el idioma del sistema. La elección se aplica a todas las aplicaciones Remy'a.

= Tema

El tema Material se comparte con tus otras aplicaciones Remy'a mediante #link("/docs/core")[Remy'a Core].

#note[
  Si un ajuste guardado no es válido, Screen Capture muestra el problema en una ventana antes de que empiece la captura. Corrige el ajuste y vuelve a ejecutar el mismo comando.
]
