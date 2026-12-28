#import "/components.typ": *

#title[Configuración]

Abre la configuración de Launcher desde *Configuración → Aplicaciones Remy'a*, o ejecuta:

#raw("remya_launcher --settings", block: true, lang: "fish")

= Inicio

Elige *Bajo demanda* (sale al cerrarse, predeterminado) o *Inicio rápido* (mantiene Launcher residente en segundo plano mediante `top.remya.launcher.gui.service` para que se abra al instante).

= Atajos

Cambia los atajos de escritorio que abren Launcher, el historial del portapapeles y caracteres, y los atajos usados dentro de Launcher. Los atajos de escritorio se guardan a través de Remy'a Core. Un toque en Super por sí solo es un atajo al soltar. Guardar un atajo de escritorio que otra acción ya usa desactiva esa otra acción. Los atajos dentro de la aplicación se pueden borrar o restablecer; asignar uno borra otro atajo del mismo ámbito. #kbd("Alt") + #kbd("1")–#kbd("9") permanecen reservados.

= Idioma

Elige el idioma de la interfaz compartido por todas las aplicaciones Remy'a, o déjalo en el idioma del sistema. La elección no cambia el locale del sistema.

= Portapapeles

Activa o desactiva el historial, establece el número máximo de elementos sin fijar (1–5000) y cuántos días conservarlos (1–365).

= Emoji

Activa el pegado con #kbd("Ctrl") + #kbd("Enter") en la ventana anterior y gestiona tus emojis recientes.

= Archivos

- *Búsqueda*: qué carpetas buscar y cuáles excluir.
- *Historial*: si el historial de archivos afecta a la búsqueda (activado de forma predeterminada), si Launcher registra lo que abres y qué otras herramientas leer (`memy` para archivos y `zoxide` para carpetas de forma predeterminada). Los datos de otras herramientas solo se leen salvo que cambies el modo de escritura. También puedes establecer cuánto tiempo conservar el historial propio de Launcher, o borrarlo.
- *Vista previa*: cuánto de un archivo cargar para la vista previa.
- *Acciones*: tus propios comandos para el editor, la terminal y el gestor de archivos.

= Más páginas

- *Web*: qué perfiles de navegador incluir y el motor de búsqueda predeterminado.
- *Aplicaciones* y *Aplicaciones ocultas*: gestiona qué aplicaciones aparecen en la búsqueda.
- *Tema*: el tema Material compartido con tus otras aplicaciones Remy'a mediante #link("/docs/core")[Remy'a Core].

Abre cualquier página directamente con `remya_launcher --settings <page>`, como `startup`, `shortcuts`, `language`, `clipboard`, `emoji`, `files-search`, `files-history`, `files-preview`, `files-actions`, `web`, `apps`, `hidden-apps` o `material-theme`.
