#import "/components.typ": *

#title[Configuración y detalles internos]

= Páginas de configuración

Páginas registradas para `remya_launcher --settings <page>` (también mostradas bajo *Configuración → Aplicaciones Remy'a*):

#table(
  columns: 2,
  table.header([ID de página], [Opciones]),
  [`startup`], [Modo de inicio: *Bajo demanda* (salir al cerrar) o *Inicio rápido* (ventana residente en segundo plano).],
  [`shortcuts`], [Atajos de escritorio para alternar, portapapeles y caracteres, además de sustituciones de atajos dentro de la aplicación.],
  [`language`], [Idioma de interfaz compartido. La misma elección se aplica a todas las aplicaciones Remy'a.],
  [`clipboard`], [Activar historial, máximo de elementos sin fijar (1–5000), días de retención (1–365).],
  [`emoji`], [Pegado con `Ctrl+Enter` en la ventana anterior de Hyprland; lista de emojis recientes.],
  [`files-search`], [Raíces de búsqueda y exclusiones.],
  [`files-history`], [Proveedores de historial externos (local, XBEL, `zoxide`, `memy`).],
  [`files-preview`], [Límites de bytes para vista previa.],
  [`files-actions`], [Comandos personalizados para editor, terminal y gestor de archivos.],
  [`web`], [Perfiles de navegador habilitados y motor de búsqueda predeterminado.],
  [`apps`, `hidden-apps`], [Lista de aplicaciones y aplicaciones ocultas.],
  [`material-theme`], [Tema Material compartido sincronizado mediante Core.],
)

= Servicios de usuario systemd

#table(
  columns: 2,
  table.header([Unidad], [Función]),
  [`top.remya.launcher.apps.service`], [Índice en segundo plano de aplicaciones instaladas.],
  [`top.remya.launcher.clipboard.service`], [Monitor del portapapeles de Wayland (`remya-launcher-clipboard`).],
  [`top.remya.launcher.gui.service`], [GUI residente precalentada (`--background`) para apertura instantánea, controlada por la preferencia `resident-startup`.],
)

= Demonio del portapapeles

- *Almacenamiento*: SQLite en `$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3`.
- *Límites*: 500 elementos sin fijar, 30 días de forma predeterminada (los fijados están exentos); selecciones de hasta 64 MiB; imágenes decodificadas de hasta 24 MP (PNG, JPEG, WebP, GIF, BMP); las imágenes de más de 20 MB conservan una miniatura.
- *Entradas sensibles*: enmascaradas en memoria hasta 45 segundos y nunca escritas en disco.
- *Sincronización de políticas*: lee la configuración desde Core por D-Bus (`top.remya.Core1`); la captura y la purga se pausan si Core no está disponible o devuelve una configuración no válida.
- *Limitación conocida*: `wlr-data-control` no informa de la aplicación de origen, por lo que no se pueden implementar de forma fiable etiquetas por aplicación ni listas de exclusión.

= Motores de búsqueda

- *Archivos*: la búsqueda de contenido usa `ripgrep`; la acción *Copiar archivo* usa `wl-copy` de `wl-clipboard`.
- *Web*: índice local del historial y marcadores de Firefox y Chromium (con favicons persistentes), creado únicamente para los perfiles activados.
- *Calculadora*: `fend-core` con masa molar química y conversiones de concentración, fechas agrupadas y en lenguaje natural, y tipos del BCE que se actualizan una vez por sesión cuando faltan o están desfasados. Un tipo de cálculo fijado y las entradas del historial fijadas se guardan con el historial.
- *Caracteres*: datos sin conexión de Emoji 18.0 en 7 idiomas. El catálogo de símbolos se genera con el mismo esquema y usa la misma búsqueda. Los símbolos también indexan alias de Unicode NamesList, nombres de Typst y Julia/LaTeX, y sinónimos cotidianos seleccionados. Una palabra clave de símbolo exacta queda por encima de coincidencias parciales de emoji.

= Dependencias

- *Requeridas*: Remy'a Core `v0.7.0`, `gtk-layer-shell`, `inter-font`.
- *Opcionales*: `ripgrep`, `wl-clipboard`.

= Pila tecnológica

Flutter 3.50.2, Rust 2024, SQLite y gtk-layer-shell. Licenciado bajo PolyForm Noncommercial 1.0.0.

Compilar desde el código fuente se explica en #link("/docs/launcher/development")[Desarrollo].

Código fuente: #link("https://github.com/remya-apps/remya-launcher")[remya-apps/remya-launcher].
