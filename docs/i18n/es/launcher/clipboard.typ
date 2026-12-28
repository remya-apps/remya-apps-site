#import "/components.typ": *

#title[Historial del portapapeles]

Pulsa #kbd("Super") + #kbd("V") (consulta #link("/docs/launcher/install#set-up-keyboard-bindings")[Configurar atajos de teclado]), #kbd("Ctrl") + #kbd("6") o escribe `;` para explorar todo lo que has copiado. #kbd("Ctrl") + #kbd("6") es el valor predeterminado y se puede cambiar en #link("/docs/launcher/settings")[Atajos]. El historial sigue registrándose en segundo plano mientras su asistente esté activado (consulta #link("/docs/launcher/install")[Instalar]).

= Qué se conserva

- Hasta 500 elementos durante 30 días de forma predeterminada. Los elementos fijados nunca se eliminan.
- Texto y otras selecciones de hasta 64 MiB.
- Imágenes (PNG, JPEG, WebP, GIF, BMP) de hasta 24 megapíxeles. Para imágenes de más de 20 MB, solo se conserva una miniatura.

Cambia los límites o desactiva el historial en #link("/docs/launcher/settings")[Configuración].

= Privacidad

- Los elementos que la aplicación de origen marca como sensibles se ocultan, se mantienen en memoria un máximo de 45 segundos y nunca se guardan en disco.
- Si #link("/docs/core")[Remy'a Core] no está en ejecución, el historial pausa el registro y la limpieza hasta que vuelva.

= Limitaciones

Launcher no puede saber qué aplicación copió un elemento. Por ello, las entradas no llevan etiqueta de aplicación y no puedes excluir aplicaciones concretas del historial.
