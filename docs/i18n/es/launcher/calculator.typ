#import "/components.typ": *

#title[Calculadora]

Pulsa #kbd("Ctrl") + #kbd("5") o escribe `=` para abrir la calculadora. Los resultados rápidos también aparecen en el ámbito predeterminado *Todo*. Los cálculos se ejecutan localmente en tu equipo.

- Matemáticas cotidianas con autocompletado y un historial de resultados anteriores.
- Valores con unidades y conversiones entre ellas.
- Cálculos químicos: masa molar y conversiones de concentración (indica una fórmula química o una masa molar), por ejemplo:
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- Enteros en diferentes bases, anchos de bits y signo.
- Inspeccionar cómo se almacena un número en FP32, FP16 o BF16.
- Conversiones de zonas horarias.
- Aritmética de fechas: suma o resta una duración (`today + 2 weeks 3 days`) o compara dos fechas (`today - 2025-01-01`).
- Tipos de cambio de divisas del Banco Central Europeo (se obtienen solo al actualizar explícitamente).

Launcher elige el tipo de cálculo a partir de lo que escribes. Fija Matemáticas, Unidades, Divisas, Fecha o Bits cuando quieres que la siguiente entrada permanezca en ese tipo. Fija una entrada del historial y sigue fijada después de cerrar Launcher y volver a abrirlo.

#showcase("/showcase/launcher/launcher-calculator.svg", "Calculadora que lee una entrada como fecha y otra como matemáticas", caption: [El mismo ámbito lee una expresión de fecha y matemáticas ordinarias. Fija un tipo para que la siguiente entrada siga siendo de esa clase.])

La inspección de FP8 sigue aplazada.
