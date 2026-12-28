#import "/components.typ": *

#title[Registro de cambios]

= v0.8.0 #release-date("2026-12-28") #badge("beta", "Beta")

- La interfaz sigue el idioma compartido de Remy'a. Elige entre 20 idiomas o conserva el idioma del sistema. La página de configuración Idioma aplica la elección a todas las aplicaciones Remy'a.
- La captura, la grabación, la edición, el OCR, la regla, la línea de comandos y las preferencias guardadas se comportan como en la `v0.7.1`.
- Requiere Remy'a Core `v0.7.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[Notas de lanzamiento en GitHub]

= v0.7.1 #release-date("2026-12-26") #badge("beta", "Beta")

- Las superposiciones de captura en varias pantallas se abren mucho más rápido.
- El inicio rápido ignora los cambios de disposición de pantallas mientras está en reposo, así que la siguiente captura sigue empezando.
- Requiere Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[Notas de lanzamiento en GitHub]

= v0.7.0 #release-date("2026-12-22") #badge("beta", "Beta")

- La captura con desplazamiento puede desplazarse a mano. Pulsa #kbd("M") o elige *Desplazar a mano*, desplaza la página y luego *Listo*.
- El desplazamiento automático deja el puntero fuera de la captura, se pausa mientras usas el puntero y te permite hacer clic donde debe girar la rueda.
- La superposición de región se abre más rápido. El inicio rápido conserva menos memoria mientras está en reposo.
- Requiere Remy'a Core `v0.6.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[Notas de lanzamiento en GitHub]

= v0.6.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *Regla de pantalla*: `remya_screen_capture ruler` mide distancias y áreas. Se ajusta a los bordes cercanos y, en una pantalla con escala, puede informar píxeles lógicos o físicos.
- Elige el micrófono en la barra de preparación de la grabación antes de que empiece una grabación.
- Los nombres de archivo de las capturas siguen un patrón. El predeterminado es `Screenshot_{date}_{time}`.
- El editor de anotaciones añade focos y rectángulos redondeados.
- Si un ajuste guardado no es válido, Screen Capture lo informa antes de que empiece la captura.
- Requiere Remy'a Core `v0.5.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[Notas de lanzamiento en GitHub]

= v0.5.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Los modos de captura de texto y QR copian el texto reconocido o los códigos QR decodificados de una región o una ventana. El reconocimiento de texto es sin conexión (PP-OCRv6), con modelos Fast, Balanced y Accurate.
- `remya_screen_capture screen` captura la pantalla bajo el puntero y muestra la barra de resultado, sin la superposición de selección.
- El editor de anotaciones muestrea colores de la captura y previsualiza cada fuente con su propio tipo de letra.
- *Cambio incompatible:* las acciones de captura son subcomandos. `remya_screen_capture --record` ahora es `remya_screen_capture record`, y `remya_screen_capture --color-picker` ahora es `remya_screen_capture color`. Actualiza los scripts y los atajos de teclado de Hyprland. `--settings [page]` y `--background` no cambian. Comandos nuevos: `window`, `text`, `qr` y `screen` (`region` sigue siendo el predeterminado).
- Descartar una captura libera sus superficies de superposición.
- Requiere Remy'a Core `v0.4.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[Notas de lanzamiento en GitHub]

= v0.4.2 #release-date("2026-11-28") #badge("beta", "Beta")

- Un cambio de disposición de pantallas cancela una captura en curso y libera el bloqueo de captura.
- Cerrar una selección libera el bloqueo antes del trabajo del portapapeles, de modo que la siguiente captura no queda bloqueada.
- Los cambios de ventana nativos esperan a que GTK haya terminado de dibujar.
- Si el backend de captura no consigue iniciarse, el atajo de captura puede reintentarlo.
- Requiere Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[Notas de lanzamiento en GitHub]

= v0.4.1 #release-date("2026-11-27") #badge("beta", "Beta")

- En modo residente, el atajo de captura podía mostrar la selección de la captura anterior y sus botones de acción.
- Requiere Remy'a Core `v0.3.0`.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[Notas de lanzamiento en GitHub]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Inicio rápido opcional (`resident-startup`, activado de forma predeterminada) mediante `top.remya.screen_capture.gui.service` (`--background`) para que las superposiciones de captura se abran al instante.
- Las selecciones arrastradas con el botón izquierdo ahora ofrecen tanto *Copiar* (`Ctrl+C`) como *Editar* (`Enter`), mientras que las selecciones con botón derecho y los clics derechos abren las herramientas de selección con *Escanear QR* (copia el texto decodificado y ofrece abrir enlaces `http`/`https`).
- Vistas previas multipantalla más nítidas, modo de selector de color separado y arrastre de región limitado a la pantalla inicial.
- Sugerencias de puntero junto a la lupa en modo región, manejo inmediato de `Esc` al enfocar la superposición, cursores de redimensionamiento en los tiradores de selección del editor, soporte de espacios de trabajo con nombre en Hyprland y un asa para la barra de grabación acoplada.
- Configuración actualizada para usar los controles de elección MD3E unificados de `remya_ui` (requiere Remy'a Core `v0.3.0`).
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[Notas de lanzamiento en GitHub]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- El tema Material compartido ahora se aplica antes de que aparezcan las ventanas de captura, editor y configuración.
- Edición de imágenes más fluida, además de avance cuadro a cuadro y tiradores de recorte en la línea temporal del editor de vídeo.
- Interruptores de audio más claros en la barra de grabación y arrastre de barra más fluido.
- La captura se recupera de forma más fiable cuando un proceso auxiliar deja de responder.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[Notas de lanzamiento en GitHub]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Nueva ventana de configuración dedicada (`remya_screen_capture --settings`); ahora Remy'a Core guarda las preferencias de grabación y del selector de color.
- La pantalla ahora se congela mientras se inicia la superposición de captura.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[Notas de lanzamiento en GitHub]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- Primera beta: capturas de región, ventana y desplazamiento, editor de anotaciones, grabación de pantalla con dibujo en vivo, recortador y exportación de vídeo y selector de color.
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[Notas de lanzamiento en GitHub]
