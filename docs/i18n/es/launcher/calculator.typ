#import "/components.typ": *

#title[Calculadora]

Pulsa #kbd("Ctrl") + #kbd("5") o escribe `=` para abrir la calculadora. #kbd("Ctrl") + #kbd("5") es el valor predeterminado y se puede cambiar en #link("/docs/launcher/settings")[Atajos]. Los resultados rápidos también aparecen en el ámbito predeterminado *Todo*. Los cálculos se ejecutan localmente en tu equipo.

- Matemáticas cotidianas con autocompletado y un historial de resultados anteriores.
- Valores con unidades y conversiones entre ellas.
- Cálculos químicos: masa molar y conversiones de concentración (indica una fórmula química o una masa molar), por ejemplo:
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- Enteros en diferentes bases, anchos de bits y signo.
- Inspeccionar cómo se almacena un número en FP32, FP16 o BF16.
- Conversiones de zonas horarias.
- Aritmética de fechas: suma o resta una duración (`today + 2 weeks 3 days`), agrupa con paréntesis (`today - (2 weeks + 3 days)`), compara dos fechas (`today - 2025-01-01` o `days until 2027-01-01`) y usa frases como `3 days ago`, `in 2 weeks`, `3 weeks after Mar 20 2026` o formas chinas como `3天后`.
- Tipos de cambio de divisas del Banco Central Europeo. Si los tipos faltan o están desfasados, Launcher los obtiene una vez en esa sesión y muestra el resultado cuando llegan. Una actualización fallida conserva los últimos tipos utilizables; aún puedes actualizar con *Actualizar* o #kbd("Ctrl") + #kbd("R"). Ese atajo es el valor predeterminado y se puede cambiar en #link("/docs/launcher/settings")[Atajos]. Los resultados de divisas muestran banderas junto a los códigos. Un importe redondeado se marca con `approx.` después del número. El tipo y la fecha del BCE van en dos líneas bajo el resultado.

Launcher elige el tipo de cálculo a partir de lo que escribes. Fija Matemáticas, Unidades, Divisas, Fecha o Bits cuando quieres que la siguiente entrada permanezca en ese tipo. Fija una entrada del historial y sigue fijada después de cerrar Launcher y volver a abrirlo.

#showcase("/showcase/launcher/launcher-calculator.svg", "Calculadora que lee una entrada como fecha y otra como matemáticas", caption: [El mismo ámbito lee una expresión de fecha y matemáticas ordinarias. Fija un tipo para que la siguiente entrada siga siendo de esa clase.])

La inspección de FP8 sigue aplazada.
