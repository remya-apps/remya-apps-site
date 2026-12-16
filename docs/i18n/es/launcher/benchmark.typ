#import "/components.typ": *

#title[Evaluación]

La evaluación del lanzamiento mide lo rápido que se abre Launcher y cuánto cuesta el proceso precalentado mientras está en reposo. Un lanzamiento solo se publica cuando el paquete instalado la supera. La línea de rendimiento del README es este resultado.

= Por qué

Launcher puede arrancar bajo demanda, o quedarse residente para que la siguiente pulsación abra una ventana que ya está lista. Los dos modos tienen que seguir siendo rápidos, y el proceso residente tiene que seguir siendo pequeño, porque se ejecuta durante toda la sesión. La comprobación usa la superposición real en Hyprland. No es una prueba de widgets.

= Cómo se mide

`benchmark/run.py`, en el repositorio de Launcher, fija los límites. El código de cronometraje y de muestreo es compartido y vive en Remy'a Core, en `tool/benchmark/`. El script mide `~/.local/bin/remya_launcher` del lanzamiento instalado.

El arranque es la mediana de 10 aperturas tras un calentamiento que se descarta. El reloj empieza antes de lanzar el comando y se detiene cuando la ventana del lanzador ha confirmado contenido de Flutter en su tamaño final. Ese instante se lee del registro del protocolo Wayland (`WAYLAND_DEBUG`), así que no incluye el retraso posterior de presentación del compositor. Una capa cuenta solo después de que su padre esté mapeado y la subsuperficie de Flutter tenga un búfer del tamaño configurado. El primer padre transparente de GTK, y un búfer que todavía tiene el tamaño anterior, no detienen el reloj.

- *Bajo demanda* ejecuta `remya_launcher --toggle` con el inicio rápido desactivado. Cada apertura es un proceso nuevo.
- *Residente* es el mismo comando con el inicio rápido activado. Responde un proceso precalentado, y la ventana se cierra con otro `--toggle`.
- *Memoria* es la mediana del PSS de ese proceso precalentado y de sus hijos durante 60 segundos en reposo, tomada tras tres aperturas y cierres.
- *CPU* es la CPU media del cgroup `top.remya.launcher.gui.service` en la misma ventana, como porcentaje de un núcleo.

La ejecución cambia la preferencia `resident-startup` y, al terminar, restaura esa preferencia y la unidad de precalentamiento. Cierra Launcher antes de empezar. Las ventanas se abren y se cierran durante varios minutos, así que deja quietos el teclado y el puntero.

Ejecútala enchufada a la corriente, en la sesión habitual de Hyprland, con las pantallas habituales y sin una compilación ni otro trabajo pesado. Compara resultados solo entre ejecuciones con las mismas pantallas.

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.3.0

Medido el 2026-12-16 en un Intel Core Ultra 7 255H con 3 pantallas. La ejecución superó la prueba. Cada cifra de arranque es la mediana de 10 aperturas.

#table(
  columns: 4,
  table.header([Métrica], [Resultado], [Límite], [Qué es]),
  [Bajo demanda], [455 ms], [600 ms], [Un proceso nuevo en cada apertura, con el inicio rápido desactivado.],
  [Residente], [106 ms], [150 ms], [Responde el proceso precalentado.],
  [Memoria], [136 MiB], [170 MiB], [Mediana del PSS de la aplicación precalentada durante 60 segundos en reposo.],
  [CPU], [0.1% de un núcleo], [1%], [CPU media de la unidad de precalentamiento en esa ventana.],
)

Launcher se abre en 106 ms con el inicio rápido, que mantiene 136 MiB residentes al 0.1% de un núcleo de CPU mientras está en reposo, o en 455 ms bajo demanda.

El registro guardado es #link("https://github.com/remya-apps/remya-launcher/blob/v0.3.0/benchmark/results/0.3.0.json")[`benchmark/results/0.3.0.json`], con cada muestra y el SHA-256 del paquete.

La preparación y las demás comprobaciones están en la página #link("/docs/launcher/development")[Desarrollo].
