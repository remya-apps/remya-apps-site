#import "/components.typ": *

#title[Usar Settings]

= Cómo moverte

- Pulsa #kbd("Ctrl") + #kbd("K"), #kbd("Ctrl") + #kbd("F") o #kbd("Ctrl") + #kbd("E") para buscar en toda la configuración. Usa las teclas de flecha para elegir un resultado, #kbd("Enter") para abrirlo y #kbd("Esc") para salir de la búsqueda.
- Pulsa #kbd("Ctrl") + #kbd("Page Up") y #kbd("Ctrl") + #kbd("Page Down") para moverte entre las páginas de la categoría actual.
- Pulsa #kbd("Alt") + #kbd("Left") para volver a la página anterior.
- La ventana se abre en 1280 × 720 y puede reducirse hasta 360 × 600, salvo que tus reglas de mosaico en Hyprland le asignen otro tamaño.

= Qué hay disponible

Esta versión enumera 489 controles en 56 páginas, y todos están marcados como disponibles. Un control puede seguir desactivado por el hardware o los servicios de este equipo. Las páginas de vista previa que solo estaban planeadas, incluidas la pantalla de bloqueo, la huella y el escritorio remoto, ya no se muestran.

#table(
  columns: 3,
  table.header([Categoría], [Funcionales / total], [Qué puedes hacer]),
  [IA], [1 / 1], [Proveedores de IA compartidos e integración con CodexBar.],
  [Sistema], [149 / 149], [Disposición de pantallas, brillo, escala, resolución y color, Luz nocturna, limpieza de almacenamiento, nombre del dispositivo e información del sistema.],
  [Sonido], [17 / 17], [Dispositivos de salida y entrada, volumen, silencio, enrutamiento por aplicación y perfiles y puertos de dispositivo.],
  [Energía y batería], [17 / 17], [Historial de batería, consumo eléctrico, umbrales de ahorro de energía y qué ocurre cuando estás inactivo.],
  [Bluetooth y dispositivos], [63 / 63], [Emparejar dispositivos Bluetooth, ratón, panel táctil, teclado y atajos, qué pantalla controla una pantalla táctil y vista previa de cámara.],
  [Red e internet], [63 / 63], [Conexiones, Wi-Fi, VPN, configuración de proxy y tráfico en vivo.],
  [Apariencia], [100 / 100], [Tema Material, fuentes y temas de código compartidos, copia de seguridad del tema, fondos de pantalla, temas de iconos y cursor, apariencia de ventanas, animaciones, espacios de trabajo y timbre del sistema.],
  [Aplicaciones], [34 / 34], [Aplicaciones predeterminadas, aplicaciones instaladas, AppImages (incluidas qué versiones aceptar), aplicaciones de inicio y aplicaciones Remy'a.],
  [Cuentas], [5 / 5], [Tu foto de perfil y nombre compartidos de Remy'a, y una sesión de quiosco de una sola aplicación.],
  [Hora e idioma], [14 / 14], [Reloj, zona horaria, hora automática, idioma, formato regional y formatos de hora y fecha de Remy'a.],
  [Accesibilidad], [10 / 10], [Tamaño del texto, lupa, preferencias de Orca, repetición de teclas y Num Lock.],
  [Privacidad y seguridad], [7 / 7], [Passkeys en una llave de seguridad USB y qué carpetas indexa LocalSearch.],
  [Actualizaciones del sistema], [9 / 9], [Buscar actualizaciones de paquetes de Arch e instalarlas (solo Arch Linux).],
)

= Aplicaciones Remy'a

La página *Aplicaciones Remy'a* enumera cada aplicación Remy'a que tienes instalada y abre su propia ventana de configuración. Bar, Launcher y Screen Capture guardan sus preferencias en sus propias ventanas en lugar de hacerlo dentro de Settings.

*Cuentas → Kiosk* pone nombre a la sesión, elige una aplicación gráfica instalada y puede iniciar una vista previa. La vista previa necesita el paquete `cage`. Una sesión de inicio llamada Remya Kiosk es una instalación de administrador aparte, para una cuenta dedicada que ya guardó este perfil.

*Privacidad y seguridad → Passkeys* selecciona una llave de seguridad USB, enumera sus passkeys y elimina una después de que introduzcas el PIN de la llave. La indexación de archivos añade o quita carpetas de LocalSearch. Quitar una carpeta no borra sus archivos.

= Cuando el sistema y tu configuración guardada no coinciden

Si el valor que guardaste para un ajuste no coincide con lo que el sistema está usando realmente, y Core no pudo adoptar el valor del sistema por sí solo, Settings muestra ambos. Elige *Adoptar sistema* para mantener el valor actual del sistema, o *Aplicar guardado* para restaurar el que tenías guardado. Las dos acciones aparecen juntas en el aviso.
