#import "/components.typ": *

#title[Registro de cambios]

= v0.5.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Los atajos globales para abrir Launcher, el historial del portapapeles y caracteres se pueden cambiar en Configuración. Un toque en Super por sí solo se registra como atajo al soltar. Launcher no instala esas asignaciones por sí mismo.
- Los atajos usados dentro de Launcher se pueden cambiar, borrar o restablecer. Las combinaciones anteriores siguen siendo los valores predeterminados. #kbd("Alt") + #kbd("1")–#kbd("9"), los prefijos de ámbito, la completación con #kbd("Right") y #kbd("Tab") para motores web permanecen fijos.
- La interfaz sigue el idioma compartido de Remy'a. La página Idioma escribe esa elección compartida, así que se aplica a todas las aplicaciones Remy'a.
- Las indicaciones del límite del portapapeles en ruso y ucraniano usan el plural correcto para cantidades como 1 y 21.
- Requiere Remy'a Core `v0.7.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[Notas de lanzamiento en GitHub]

= v0.4.0 #release-date("2026-12-22") #badge("beta", "Beta")

- La calculadora acepta fechas agrupadas y en lenguaje natural, incluidos paréntesis, nombres de meses, frases como `3 days ago` e `in 2 weeks`, y formas chinas. Las mismas lecturas aparecen en Todo cuando la consulta es claramente un cálculo de fecha.
- Los tipos de cambio que faltan o están desfasados se actualizan una vez por sesión. Los resultados de divisas muestran banderas, ponen `approx.` después de un importe redondeado y listan el tipo y la fecha del BCE en dos líneas. Actualizar sigue disponible si una actualización falla.
- Cambiar de ámbito con #kbd("Ctrl") + un número conserva la consulta actual.
- Los símbolos se pueden encontrar por nombres cotidianos y comandos de LaTeX, como `in`, `belong to` o `\in` para ∈. Un nombre de símbolo exacto queda por encima de los emojis que solo contienen esa palabra.
- Requiere Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[Notas de lanzamiento en GitHub]

= v0.3.0 #release-date("2026-12-16") #badge("beta", "Beta")

- Aritmética de fechas: suma o resta una duración, compara dos fechas y convierte una hora entre zonas.
- Fija un tipo de cálculo (Matemáticas, Unidades, Divisas, Fecha o Bits) para que la siguiente entrada permanezca en ese tipo. Las entradas del historial fijadas siguen fijadas después de cerrar y volver a abrir Launcher.
- Los resultados de archivos usan los iconos de archivo Material compartidos. Las vistas previas incluyen imágenes SVG y de mapa de bits.
- Requiere Remy'a Core `v0.5.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[Notas de lanzamiento en GitHub]

= v0.2.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Las aplicaciones, los archivos, los marcadores y el historial del navegador comparten una clasificación, de modo que *Todo* muestra primero el resultado más relevante.
- Haz clic derecho en un resultado para abrir sus acciones.
- Cada tipo de resultado tiene su propia forma de glifo.
- Los símbolos comparten el catálogo de emoji generado y su búsqueda.
- Copiar un carácter, o una respuesta de la calculadora, cierra Launcher cuando el servicio del portapapeles guarda la copia.
- Requiere Remy'a Core `v0.4.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[Notas de lanzamiento en GitHub]

= v0.1.1 #release-date("2026-11-27") #badge("beta", "Beta")

- En modo residente, la primera #kbd("Esc"), #kbd("Enter") u otra tecla tras volver a abrir Launcher ya no se pierde.
- Sigue compilado sobre Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[Notas de lanzamiento en GitHub]

= v0.1.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Primer lanzamiento Beta, compilado sobre Remy'a Core `v0.3.0`.
- Arranque residente configurable (`--background` y `top.remya.launcher.gui.service`), controlado mediante *Modo de inicio* en Configuración.
- Punto de entrada directo a Caracteres (`remya_launcher --characters` y #kbd("Ctrl") + #kbd("8")) con filtros unificados *Todo*, *Emoji* y *Símbolos*.
- Cálculos químicos en la Calculadora: masa molar y conversiones de concentración.
- Atajos de ámbito y navegación unificados (#kbd("Ctrl") + #kbd("1") para Todo, #kbd("Ctrl") + #kbd("2") para Aplicaciones, #kbd("Ctrl") + #kbd("8") para Caracteres; #kbd("Right") para autocompletar rutas de archivo y URLs; #kbd("Tab") para rotar motores de búsqueda web).
- Favicons persistentes en el historial web entre sesiones.
- Controles de elección Material Design 3 Expressive unificados en la configuración de Archivos y Web.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[Notas de lanzamiento en GitHub]

= v0.1.0-dev.20261118.0 #release-date("2026-11-18") #badge("dev", "Dev")

- Primer lanzamiento de desarrollo versionado.
- Búsqueda Todo y Aplicaciones, y un selector de Ventanas.
- Archivos: búsqueda por nombre y contenido, vistas previas y acciones.
- Web: perfiles de navegador opcionales y palabras clave de motores de búsqueda.
- Calculadora, Emoji 18 y Símbolos sin conexión e historial del portapapeles.
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Notas de lanzamiento en GitHub]
