#import "/components.typ": *

#title[Primeros pasos]

Remy'a Apps es una suite de aplicaciones de escritorio con Material Design 3 Expressive para Hyprland. Cada aplicación se instala y ejecuta por separado, así que puedes elegir solo las que quieras.

= Las aplicaciones

- #link("/docs/bar")[*Bar*] — una barra de estado con espacios de trabajo, multimedia, monitor del sistema, temporizadores, un estante, uso de IA, notificaciones, indicadores en pantalla de volumen y brillo, y Configuración rápida.
- #link("/docs/screen-capture")[*Screen Capture*] — capturas de pantalla (incluida la captura con desplazamiento, automática o a mano, y la pantalla actual), reconocimiento de texto sin conexión, escaneo de QR, un editor de anotaciones, grabación de pantalla con recortador, un selector de color y una regla de pantalla.
- #link("/docs/launcher")[*Launcher*] — un lanzador centrado en el teclado para aplicaciones, archivos, búsqueda web, ventanas abiertas, una calculadora (incluidas las fechas y las divisas), emojis y símbolos, e historial del portapapeles.
- #link("/docs/settings")[*Settings*] — una aplicación de configuración del sistema para tu escritorio, además de un acceso directo a la configuración propia de cada aplicación Remy'a instalada.

Cada aplicación también necesita *Remy'a Core*. No lo eliges como las aplicaciones anteriores: es un pequeño servicio en segundo plano que se instala una sola vez junto con cualquier aplicación y mantiene sincronizados tu tema, cuenta y configuración entre ellas. Consulta #link("/docs/core")[Core] para ver los detalles.

= Requisitos

- Arch Linux, NixOS u otra distribución de Linux en un PC de 64 bits (`x86_64`).
- Una sesión de Hyprland.
- En Arch Linux, un asistente de AUR como `paru` o `yay`. En NixOS, una configuración del sistema basada en flakes. En otras distribuciones, se instala desde los archivos de lanzamiento descargables.

= Madurez

#note[
  La suite es joven y la madurez varía según la aplicación. Core, Bar, Screen Capture y Launcher están en *Beta*. Settings es una vista previa *Dev*. Espera asperezas e instala o actualiza siempre Core antes que las aplicaciones.
]

= Siguientes pasos

- #link("/docs/start/install")[Instala] las aplicaciones que quieras.
- Lee las #link("/docs/start/release-notes")[notas de lanzamiento] para ver qué ha cambiado recientemente.
