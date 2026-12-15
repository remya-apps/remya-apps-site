#import "/components.typ": *

#title[Detalles internos]

= Pila

Flutter 3.50.2, Rust 2024, PipeWire y GStreamer. Los componentes de UI provienen del paquete compartido `remya_ui`.

= Relación con Core

Settings es un proceso Flutter desechable. #link("/docs/core")[Remy'a Core] (`remyad`) gestiona la reconciliación con el sistema, la validación, la elevación de privilegios y la persistencia, por lo que cerrar Settings libera su memoria gráfica sin interrumpir ningún servicio en segundo plano.

- *Catálogo dirigido por Core*: Settings lee `Get("catalog")`, `Get("page:<id>")` y `Search` sobre la interfaz D-Bus de sesión `top.remya.Core1` en lugar de incluir su propia copia estática de las páginas.
- *Manejo de conflictos*: cuando la configuración guardada de una función gestionada discrepa de la lectura en vivo del sistema, Settings muestra ambos valores. *Adoptar sistema* y *Aplicar guardado* lo resuelven en cualquier dirección.
- *Actualizaciones del sistema*: la página Actualizaciones del sistema usa el asistente con privilegios `remya-core-update` de Core.

= Directorio de aplicaciones Remy'a

El directorio enumera las aplicaciones registradas como archivos JSON bajo:

- `$XDG_DATA_HOME/remya/apps/*.json`
- `<XDG_DATA_DIRS>/remya/apps/*.json` — por ejemplo `/usr/share/remya/apps/*.json` para paquetes del sistema.

Seleccionar una aplicación llama a `OpenApp`, lo que lanza la ventana `--settings` de esa aplicación. Bar, Launcher y Screen Capture gestionan sus propias preferencias de aplicación.

= Integraciones del sistema

Las páginas implementadas controlan estos componentes del sistema:

#table(
  columns: 2,
  table.header([Área], [Respaldado por]),
  [Luz nocturna], [`hyprsunset`],
  [Política de inactividad], [`hypridle`],
  [Fondos de pantalla], [`hyprpaper`],
  [Red], [NetworkManager],
  [Vista previa de cámara], [PipeWire, GStreamer 1.28+],
  [Estado de cifrado de volúmenes], [UDisks2 (solo lectura)],
  [Impresoras], [CUPS],
  [Aplicaciones predeterminadas, inicio automático], [Asociaciones MIME, entradas de inicio automático XDG],
  [Passkeys], [libfido2 (USB FIDO2). La llave necesita gestión de credenciales, un PIN y acceso del escritorio a su dispositivo hidraw.],
  [Vista previa de quiosco], [`cage`, en una sesión de usuario temporal.],
  [Indexación de archivos], [Ajustes del minero LocalSearch (Tracker 3).],
  [Fuentes y formatos compartidos], [`remya/shared/typography.toml` y `formats.toml`.],
)

= Ventana

La entrada de escritorio es `top.remya.settings` (`gtk-launch top.remya.settings`). Settings solicita una ventana de 1280 × 720 píxeles lógicos con un mínimo de 360 × 600, sujeta a las reglas de mosaico de Hyprland.
