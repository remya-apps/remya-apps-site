#import "/components.typ": *

#title[Evaluación]

La evaluación del lanzamiento mide lo rápido que se abre la superposición de región y cuánto cuesta el proceso preparado mientras está en reposo. Un lanzamiento solo se publica cuando el paquete instalado la supera. La línea de rendimiento del README es este resultado.

= Por qué

Un atajo de captura solo sirve si la superposición está lista antes de que cambie lo que hay en pantalla. Screen Capture puede arrancar bajo demanda o quedarse residente. El proceso residente también tiene que seguir siendo pequeño, porque espera el siguiente atajo. La comprobación abre la superposición de región real en cada pantalla conectada. No graba vídeo ni abre el editor.

= Cómo se mide

`benchmark/run.py`, en el repositorio de Screen Capture, fija los límites. El código de cronometraje y de muestreo es compartido y vive en Remy'a Core, en `tool/benchmark/`. El script mide el `~/.local/bin/remya_screen_capture` instalado.

El arranque es la mediana de 10 aperturas tras un calentamiento que se descarta. El reloj empieza antes de lanzar el comando y se detiene cuando la superposición de región de cada pantalla ha confirmado contenido de Flutter en su tamaño final. Ese instante se lee del registro del protocolo Wayland, así que no incluye el retraso posterior de presentación del compositor. Una capa cuenta solo después de que su padre esté mapeado y la subsuperficie de Flutter tenga un búfer del tamaño configurado.

- *Bajo demanda* ejecuta `remya_screen_capture region` con el inicio rápido desactivado. Cada apertura es un proceso nuevo. Escape la cierra.
- *Residente* es el mismo comando con el inicio rápido activado. Responde el proceso preparado.
- *Memoria* es la mediana del PSS de ese proceso preparado y de sus hijos durante 60 segundos en reposo, tomada tras tres aperturas y cierres.
- *CPU* es la CPU media del cgroup `top.remya.screen_capture.gui.service` en la misma ventana, como porcentaje de un núcleo.

La ejecución cambia `resident-startup` y, al terminar, lo restaura junto con la unidad preparada. Cierra Screen Capture antes de empezar. Las superposiciones se abren y se cierran durante varios minutos, así que deja quietos el teclado y el puntero.

Ejecútala enchufada a la corriente, en la sesión habitual de Hyprland, con las pantallas habituales y sin una compilación ni otro trabajo pesado. Compara resultados solo entre ejecuciones con las mismas pantallas. Como el reloj espera a cada salida, otra disposición de monitores es otra medición.

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.7.0

Medido el 2026-12-22 en un Intel Core Ultra 7 255H con 3 pantallas. Cada cifra de arranque es la mediana de 10 aperturas. Los límites de este lanzamiento son 500 ms, 100 MiB y 1% de CPU.

#table(
  columns: 4,
  table.header([Métrica], [Resultado], [Límite], [Qué es]),
  [Bajo demanda], [591 ms], [500 ms], [Un proceso nuevo en cada apertura, con el inicio rápido desactivado.],
  [Residente], [528 ms], [500 ms], [Responde el proceso preparado, en cada pantalla.],
  [Memoria], [64 MiB], [100 MiB], [Mediana del PSS de la aplicación preparada durante 60 segundos en reposo.],
  [CPU], [0.1% de un núcleo], [1%], [CPU media de la unidad preparada en esa ventana.],
)

La superposición de región se abre en 528 ms con el inicio rápido, que mantiene 64 MiB residentes al 0.1% de un núcleo de CPU mientras está en reposo, o en 591 ms bajo demanda.

El registro guardado es #link("https://github.com/remya-apps/remya-screen-capture/blob/v0.7.0/benchmark/results/0.7.0.json")[`benchmark/results/0.7.0.json`], con cada muestra y el SHA-256 del paquete.

La preparación y las demás comprobaciones están en la página #link("/docs/screen-capture/development")[Desarrollo].
