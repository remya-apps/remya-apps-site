#import "/components.typ": *

#title[Registro de cambios]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Las aplicaciones Remy'a comparten un idioma de interfaz. El valor predeterminado sigue el idioma del sistema. Elegir un idioma no cambia el locale del sistema. Las traducciones que faltan siguen en inglés.
- Los atajos de teclado pueden ejecutarse al pulsar una tecla o al soltarla. Super izquierda o derecha por sí sola solo se permite como atajo al soltar. Los atajos existentes sin marca de soltar siguen siendo atajos al pulsar.
- Las lecturas de la cámara para el brillo automático pueden ejecutarse cada número entero de minutos de 1 a 120. El valor predeterminado es 5. Las opciones anteriores 1, 5, 15 y 30 siguen funcionando.
- Una habitación oscura se atenúa de inmediato: la primera lectura de la cámara por debajo de 1 lux usa la curva predeterminada en lugar de conservar el brillo actual.
- Una cámara cubierta detiene las lecturas programadas y deja el brillo sin cambios. Las lecturas se reanudan cuando termina la pausa (pantallas encendidas, tapa abierta o al despertar), o cuando el brillo automático se vuelve a activar. Un interruptor de privacidad que ya está cerrado no se inicia.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[Notas de lanzamiento]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- El brillo automático puede seguir la luz en cada pantalla compatible. Está desactivado hasta que lo actives. Core usa un sensor de luz ambiental o una estimación de luz diurna, y usa una cámara solo si seleccionas una.
- Un cambio manual de brillo se mantiene hasta que cambia la luz. Puedes restablecer el brillo aprendido y puedes dejar una pantalla fuera.
- Es menos probable que un cambio del tema o de la apariencia compartidos quede bloqueado tras otra actualización.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[Notas de lanzamiento]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- Cuando una preferencia del sistema gestionada cambia fuera de Remy'a, Core actualiza su instantánea guardada al refrescar si puede verificar el valor nuevo. Esa actualización no vuelve a escribir en el escritorio. Las confirmaciones pendientes y las escrituras fallidas se dejan como están.
- Temas de código compartidos para el resaltado de sintaxis, iconos de archivo Material compartidos y vistas previas de imágenes que incluyen SVG y más formatos de mapa de bits.
- Un registro de aplicación modificado se recoge en la siguiente solicitud. Core no necesita reiniciarse.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[Notas de lanzamiento]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Formatos de hora y fecha y listas de fuentes compartidos para las aplicaciones Remy'a: hora de 12 o 24 horas, fecha corta, primer día de la semana y fuentes de pantalla, monoespaciada y de emoji.
- La búsqueda de configuración coloca primero los nombres e IDs exactos, luego los prefijos y después las coincidencias más amplias.
- Repetición de teclado, Num Lock, atajos según la distribución y perfiles y puertos de dispositivos de sonido.
- Llaves de seguridad USB: enumerar y eliminar passkeys detectables. Sesiones de quiosco de una sola aplicación, con una vista previa anidada y una sesión de inicio de sesión opcional.
- Exportación y restauración del tema Material compartido, y vistas previas compartidas de archivos y texto para las aplicaciones Remy'a.
- El servicio en segundo plano usa menos memoria tras una recarga.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[Notas de lanzamiento]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Servicio compartido de cuenta de Google: flujo OAuth de escritorio con PKCE S256 + OpenID Connect y tokens almacenados en el depósito de claves Secret Service (`libsecret`), sincronización opcional de foto de perfil, instantáneas de solo lectura de Google Calendar y lectura/escritura de Google Tasks.
- Aislamiento de atenuación de pantalla por salida mediante `hyprsunset`, y una variable de entorno opcional `REMYA_BACKLIGHT_RAW_ONE` para paneles verificados con retroiluminación sin procesar en `1`.
- Controles de elección MD3E unificados (`SettingsSegmentedButton` y `SettingChoice`) en `remya_ui`.
- Shells de desarrollo para NixOS (`shell.nix`, `nix/flutter-shell.nix`) y guía de depuración.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[Notas de lanzamiento]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Tema Material y foto de perfil compartidos, editables desde cualquier aplicación Remy'a.
- Elección de a qué pantalla pertenece una pantalla táctil.
- Muestra si cada volumen de disco está cifrado (solo lectura).
- Más fiable: límites de tiempo al esperar credenciales y las aplicaciones se reconectan automáticamente a las actualizaciones en vivo.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[Notas de lanzamiento]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Primera beta independiente, separada de Settings: el servicio en segundo plano, la herramienta de línea de comandos `remya`, el almacenamiento para preferencias de aplicaciones, el manejo cuidadoso de la configuración del sistema y el actualizador opcional del sistema.
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[Notas de lanzamiento]
