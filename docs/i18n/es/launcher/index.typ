#import "/components.typ": *

#title[Resumen]

Remy'a Launcher es un lanzador centrado en el teclado para Hyprland. Un único cuadro de búsqueda encuentra aplicaciones, archivos, marcadores e historial del navegador y ventanas abiertas, y además sirve como calculadora, selector de emojis y tu historial del portapapeles.

#warning[
  Launcher está en *Beta*. Necesita que #link("/docs/core")[Remy'a Core] esté instalado junto con él, y los atajos o el comportamiento aún pueden evolucionar.
]

#showcase("/showcase/launcher/launcher-all.svg", "Búsqueda de Launcher que mezcla aplicaciones, archivos y cálculos", caption: [Un único cuadro de búsqueda ordena juntas aplicaciones, archivos, páginas y cálculos.])

= Aspectos destacados

- *Aplicaciones y ventanas*: abre aplicaciones, salta a sus ventanas abiertas o cambia entre ventanas de Hyprland.
- *Archivos*: busca por nombre o dentro de los archivos, con iconos de archivo compartidos, una vista previa en vivo (incluidas imágenes SVG y de mapa de bits) y acciones rápidas.
- *Web*: abre marcadores e historial de Firefox y Chromium (opcional), o busca en la web con palabras clave.
- *Calculadora*: matemáticas, unidades, química, fechas agrupadas y en lenguaje natural, zonas horarias y tipos de cambio, todo en tu equipo. Los tipos que faltan o están desfasados se actualizan una vez por sesión. Fija un tipo de cálculo y fija entradas del historial para que sigan fijadas después de cerrar y volver a abrir Launcher.
- *Caracteres (Emoji y símbolos)*: el conjunto completo de Emoji 18.0 en 7 idiomas además de símbolos, buscables sin conexión por nombre, incluidos nombres cotidianos y de LaTeX.
- *Historial del portapapeles*: todo lo que copias, incluidas imágenes, con fijado.
- *Inicio rápido opcional*: mantén Launcher residente en segundo plano para que se abra al instante.
- *Tu idioma y tus atajos*: la interfaz sigue el idioma compartido de Remy'a. Los atajos de escritorio y los de dentro de la aplicación se pueden cambiar en Configuración. Las combinaciones de abajo son los valores predeterminados.

Todo es accesible desde el teclado: cambia de ámbito con #kbd("Ctrl") + #kbd("1")–#kbd("8") o un prefijo de un solo carácter. Cambiar de ámbito con esos atajos conserva la consulta actual.

= Primeros pasos

+ #link("/docs/launcher/install")[Instala Launcher] y #link("/docs/launcher/install#set-up-keyboard-bindings")[asígnalo a teclas] en Hyprland.
+ Aprende a #link("/docs/launcher/search")[buscar y abrir].
+ La #link("/docs/launcher/benchmark")[evaluación] mide el tiempo de ambos modos de arranque y la memoria residente de este lanzamiento.
