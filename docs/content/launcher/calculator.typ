#import "/components.typ": *

#title[Calculator]

Press #kbd("Ctrl") + #kbd("5") or type `=` to open the calculator. Quick results also appear in the default *All* scope. Calculations run locally on your machine.

- Everyday math with completions and a history of past results.
- Values with units, and conversions between them.
- Chemistry calculations: molar mass and concentration conversions (provide a chemical formula or molar mass), for example:
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- Integers in different bases, bit widths and signedness.
- Inspect how a number is stored as FP32, FP16 or BF16.
- Time zone conversions.
- Date arithmetic: add or subtract a duration (`today + 2 weeks 3 days`), or compare two dates (`today - 2025-01-01`).
- Currency exchange rates from the European Central Bank (fetched only on explicit refresh).

Launcher picks the calculation type from what you type. Pin Math, Units, Currency, Date or Bits when you want the next input to stay in that type. Pin a history entry and it is still pinned after you close Launcher and open it again.

#showcase("/showcase/launcher/launcher-calculator.svg", "Calculator reading one input as a date and another as math", caption: [The same scope reads a date expression and ordinary math. Pin a type to keep the next input in that kind.])

FP8 inspection remains deferred.
