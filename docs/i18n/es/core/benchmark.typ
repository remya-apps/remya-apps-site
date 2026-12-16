#import "/components.typ": *

#title[Evaluación]

Core tiene dos mediciones distintas. La comprobación de recarga es propia de Core. La comprobación de arranque y residencia es el código compartido que Bar, Launcher y Screen Capture ejecutan en cada lanzamiento.

= Memoria al recargar

`benchmark/reload_memory.py` busca memoria que `remyad` sigue ganando cada vez que recarga. Un demonio que crece en cada recarga no se ve en una sola muestra en reposo.

El script no compila nada. Indícale una compilación de lanzamiento de `remyad` y `remya` (de forma predeterminada, `target/release`). Cada ejecución inicia el demonio dentro de `dbus-run-session` con un directorio personal temporal, así que no lee ni escribe tu configuración real. Hace un calentamiento con un `remya reload`, lee el PSS, el PSS anónimo y el PSS de archivo en `/proc/<pid>/smaps_rollup`, luego repite `remya reload` y vuelve a leer.

Lo predeterminado son 3 recargas después del calentamiento. La ejecución falla cuando el crecimiento del PSS alcanza 5120 KiB (5 MiB). `--trend` imprime la serie de cada recarga, con 16 recargas y 0.7 segundos entre ellas. `--json` imprime las muestras para una comparación.

#raw("cargo build --release\npython benchmark/reload_memory.py --runs 3", block: true, lang: "fish")

Esta comprobación no tiene un archivo de resultados con versión. Aprueba o suspende según el límite de crecimiento, y no publica un presupuesto de reposo. Las aplicaciones con interfaz publican sus propios resultados. Consulta #link("/docs/bar/benchmark")[Bar], #link("/docs/launcher/benchmark")[Launcher] y #link("/docs/screen-capture/benchmark")[Screen Capture].

= Código compartido de arranque y residencia

`tool/benchmark/` es lo que importan esas aplicaciones. Hace dos trabajos:

- *Arranque.* Se analiza un registro de depuración de Wayland hasta que la superficie de capa de la aplicación está mapeada y su subsuperficie de Flutter tiene un búfer del tamaño configurado. El reloj empieza antes de lanzar el proceso y se detiene en esa confirmación. El retraso de presentación del compositor queda fuera. Se descarta la primera apertura de cada modo. El tiempo que se informa es la mediana de las 10 siguientes.
- *Residencia.* En una unidad de usuario de systemd en ejecución, el PSS se suma en el proceso principal y en sus hijos (el tamaño de conjunto residente, si un hijo no permite el volcado). La CPU es el uso de `cpu.stat` del cgroup en la misma ventana, repartido de forma que un núcleo ocupado equivale al 100%. La ejecución falla si la unidad se reinicia a mitad de la muestra.

El `benchmark/run.py` de cada aplicación elige el comando, la unidad de systemd, los límites y la frase resumen. Un candidato a lanzamiento se publica cuando ese paquete tiene un resultado que supera la prueba. El método y las cifras actuales están en la página de evaluación de cada aplicación.
