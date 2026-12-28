#import "/components.typ": *

#title[Configuración y detalles internos]

= Preferencias

Desde la `v0.2.0`, las preferencias de grabación y del selector de color residen en Remy'a Core bajo `AppPreferences('remya-screen-capture')`. La ventana de configuración (`--settings [page]`) expone estas páginas:

#table(
  columns: 2,
  table.header([ID de página], [Claves]),
  [`screenshot`], [Patrón del nombre de archivo guardado (`fileName`, predeterminado `Screenshot_{date}_{time}`, como máximo 200 caracteres, sin `/`).],
  [`recording`], [Interruptores predeterminados para audio del sistema, micrófono y captura del cursor. El dispositivo de entrada se elige en la barra de preparación de la grabación.],
  [`color-picker`], [Acción al elegir (`copyAndOpen`, `copyOnly`, `openOnly`), formato predeterminado, lista de formatos habilitados, formato en mayúsculas y tamaño del historial (0–128).],
  [`text-recognition`], [Acción (`copyAndShow`, `copyOnly`, `openOnly`), disposición (`auto`, `lines`, `paragraph`, `code`), restauración de símbolos, modelo (`tiny`, `small`, `medium`) y origen de descarga.],
  [`startup`], [Modo de inicio (booleano `resident-startup`, predeterminado `true`), que controla si `top.remya.screen_capture.gui.service` permanece preparado en segundo plano.],
  [`language`], [Idioma de interfaz compartido (20 idiomas, idioma del sistema de forma predeterminada). La elección se aplica a todas las aplicaciones Remy'a mediante #link("/docs/core")[Remy'a Core].],
  [`material-theme`], [Tema Material compartido sincronizado mediante #link("/docs/core")[Remy'a Core].],
)

= Canalización de captura

- *Congelación al iniciar*: cada salida se captura con Wayland screencopy en memoria compartida, con `grim` como alternativa para todo el lote, y se muestra sin un viaje de ida y vuelta por PNG, de modo que se captura la interfaz transitoria, con vistas previas multipantalla nítidas.
- *Captura con desplazamiento*: desplazamiento automático mediante `zwlr_virtual_pointer_v1`, u observación mientras el usuario desplaza. La unión de PNG se hace en Rust. Los cambios solo al pasar el puntero y los desplazamientos hacia atrás no se añaden dos veces.
- *Escaneo QR*: decodificación de códigos QR en Rust usando `rqrr`.
- *Reconocimiento de texto*: PP-OCRv6 sin conexión en el crate de Rust `ocr`. Fast cubre 49 idiomas y omite el japonés. Balanced y Accurate cubren 50 idiomas. Los archivos de modelo viven en `$XDG_DATA_HOME/remya-screen-capture/ocr`.
- *Muestras de color*: los fotogramas congelados del selector de color se decodifican a RGBA8 en Rust.
- *Grabación*: backend GPU Screen Recorder. La barra de preparación enumera los dispositivos de entrada de micrófono mientras el audio del micrófono está activado.
- *Regla de pantalla*: ajuste a bordes en una salida, informado en píxeles lógicos (divididos por la escala de la salida) o píxeles físicos.
- *Editor de vídeo*: `libmpv` para vista previa precisa por cuadro y `ffmpeg` para recorte y exportación.
- *Portapapeles*: portapapeles de Wayland mediante `wl-clipboard`.

= Dependencias

#table(
  columns: 2,
  table.header([Propósito], [Paquetes de Arch]),
  [Capturas de pantalla, portapapeles, UI], [`grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `wayland-protocols`, `inter-font`, `fontconfig`],
  [Grabación y editor de vídeo], [`gpu-screen-recorder`, `ffmpeg`, `mpv`, `libepoxy`],
)

= Servicio en segundo plano

Una unidad de usuario opcional `top.remya.screen_capture.gui.service` mantiene un proceso preparado en ejecución (`--background`) para que las superposiciones aparezcan al instante. Está activada de forma predeterminada y respeta la preferencia `resident-startup` en la página de configuración `startup`.

= Pila tecnológica

Flutter 3.50.2, Rust 2024, GPU Screen Recorder, libmpv y FFmpeg. Licenciado bajo PolyForm Noncommercial 1.0.0.

Compilar desde el código fuente, incluida la regeneración del puente, se explica en #link("/docs/screen-capture/development")[Desarrollo].

Código fuente: #link("https://github.com/remya-apps/remya-screen-capture")[remya-apps/remya-screen-capture].
