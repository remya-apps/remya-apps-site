#import "/components.typ": *

#title[Remy'a Settings]

Remy'a Settings es una aplicación de configuración con Material Design 3 Expressive para tu escritorio Hyprland. Reúne pantallas, sonido, energía, dispositivos, red, apariencia y más en una sola ventana, y te ofrece un único lugar para abrir la configuración de cada aplicación Remy'a instalada.

#warning[
  Settings es una *vista previa de desarrollo temprana* (`Dev`). Las páginas de este lanzamiento están implementadas. Un control permanece desactivado cuando este hardware, servicio o permiso no puede usarlo.
]

= Qué puedes hacer

- Cambiar ajustes del sistema en 13 categorías: pantallas y Luz nocturna, dispositivos de sonido y volumen por aplicación, batería y ahorro de energía, Bluetooth y dispositivos de entrada, Wi-Fi y VPN, fondos de pantalla, temas y fuentes, aplicaciones predeterminadas, hora e idioma, y actualizaciones del sistema.
- En Cuentas, configura una sesión de quiosco que ejecuta una aplicación. En Privacidad y seguridad, gestiona las passkeys de una llave de seguridad USB y elige qué carpetas se indexan.
- En Colores y temas, elige las fuentes de pantalla, monoespaciada y de emoji que usan las aplicaciones Remy'a, y los temas de código claro y oscuro que usan para el resaltado de sintaxis. En Idioma y región, elige su formato de hora, la fecha corta y el primer día de la semana.
- Buscar cualquier ajuste desde un único cuadro de búsqueda.
- Elegir un tema Material y una foto de perfil compartidos que también usan otras aplicaciones Remy'a.
- Abrir la ventana de configuración dedicada de cada aplicación Remy'a instalada desde una sola lista.

Settings es una ventana ligera: cerrarla nunca detiene nada que se esté ejecutando en segundo plano. Tus cambios los conserva #link("/docs/core")[Remy'a Core], el servicio compartido en segundo plano instalado junto con cada aplicación Remy'a.

= Más información

- #link("/docs/settings/install")[Instalar y actualizar]
- #link("/docs/settings/using-settings")[Usar Settings] — cada categoría y lo que está disponible hoy
- #link("/docs/settings/changelog")[Registro de cambios]
- #link("/docs/settings/whats-next")[Próximamente]
- #link("/docs/settings/development")[Desarrollo] — organización del repositorio y comprobaciones que hay que ejecutar
