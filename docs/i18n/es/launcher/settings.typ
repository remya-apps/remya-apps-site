#import "/components.typ": *

#title[Configuración]

Abre la configuración de Launcher desde *Configuración → Aplicaciones Remy'a*, o ejecuta:

#raw("remya_launcher --settings", block: true, lang: "fish")

= Inicio

Elige *Bajo demanda* (sale al cerrarse, predeterminado) o *Inicio rápido* (mantiene Launcher residente en segundo plano mediante `top.remya.launcher.gui.service` para que se abra al instante).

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

Abre cualquier página directamente con `remya_launcher --settings <page>`, como `startup`, `clipboard`, `emoji`, `files-search`, `files-history`, `files-preview`, `files-actions`, `web`, `apps`, `hidden-apps` o `material-theme`.
