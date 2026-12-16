#import "/components.typ": *

#title[Evaluación]

La evaluación del lanzamiento comprueba que una Bar instalada se mantiene dentro de un presupuesto de memoria y CPU mientras está en reposo en una sesión real de Hyprland. Un lanzamiento solo se publica cuando ese paquete la supera. La línea de rendimiento del README es este resultado.

= Por qué

Bar arranca con la sesión gráfica y sigue en ejecución, así que un lanzamiento que pase a usar más memoria o CPU sin hacerse notar aparece aquí. La comprobación no cronometra la animación de las ventanas emergentes ni el primer arranque. La barra ya está en marcha, y la pregunta es cuánto cuesta mientras no la usas.

= Cómo se mide

`benchmark/run.py`, en el repositorio de Bar, fija los límites. El código de muestreo es el mismo de las demás aplicaciones Remy'a y vive en Remy'a Core, en `tool/benchmark/`. El script mide el comando del lanzamiento instalado, `~/.local/bin/remya_bar`, y no una compilación de depuración.

- Espera dos minutos para que terminen las primeras actualizaciones del clima, del uso de IA y de la cuenta.
- Durante los cinco minutos siguientes muestrea el tamaño de conjunto proporcional (PSS) de la barra y de sus procesos hijos, y el tiempo de CPU del cgroup `top.remya.bar.service`.
- La memoria es la mediana del PSS, en MiB. Un hijo que no permite el volcado pasa al tamaño de conjunto residente.
- La CPU es la media del cgroup en esa ventana, como porcentaje de un núcleo. 100% significa que un núcleo está ocupado todo el tiempo.
- La ejecución falla cuando cualquiera de los dos valores supera su límite. Si el servicio se reinicia durante la ventana, la ejecución falla y no informa una muestra mezclada.

Ejecútala enchufada a la corriente, en la sesión de Hyprland que usas de verdad, con las pantallas habituales y sin una compilación ni otro trabajo pesado. Deja quietas la barra y sus paneles. Compara resultados solo entre ejecuciones con las mismas pantallas.

#raw("python benchmark/run.py", block: true, lang: "fish")

`python benchmark/run.py --output result.json` escribe el mismo registro que el lanzamiento guarda en el repositorio.

= v0.5.0

Medido el 2026-12-16 en un Intel Core Ultra 7 255H con 3 pantallas. La ejecución superó la prueba.

#table(
  columns: 4,
  table.header([Métrica], [Resultado], [Límite], [Qué es]),
  [Memoria], [274 MiB], [375 MiB], [Mediana del PSS de la barra y de sus hijos durante cinco minutos en reposo.],
  [CPU], [5.6% de un núcleo], [16%], [CPU media de `top.remya.bar.service` en la misma ventana.],
)

La barra residente usa 274 MiB y el 5.6% de un núcleo de CPU mientras está en reposo.

El registro guardado es #link("https://github.com/remya-apps/remya-bar/blob/v0.5.0/benchmark/results/0.5.0.json")[`benchmark/results/0.5.0.json`]. Incluye el SHA-256 del paquete medido, así que la cifra queda ligada a ese archivo.

La preparación y las demás comprobaciones están en la página #link("/docs/bar/development")[Desarrollo].
