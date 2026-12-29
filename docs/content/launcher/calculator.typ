#import "/components.typ": *

#title[Calculator]

Press #kbd("Ctrl") + #kbd("5") or type `=` to open the calculator. #kbd("Ctrl") + #kbd("5") is the default and can be changed in #link("/docs/launcher/settings")[Shortcuts]. Quick results also appear in the default *All* scope. Calculations run locally on your machine.

- Everyday math with completions and a history of past results.
- Values with units, and conversions between them.
- Chemistry calculations: molar mass and concentration conversions (provide a chemical formula or molar mass), for example:
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- Integers in different bases, bit widths and signedness.
- Inspect how a number is stored as FP32, FP16 or BF16.
- Time zone conversions.
- Date arithmetic: add or subtract a duration (`today + 2 weeks 3 days`), group with parentheses (`today - (2 weeks + 3 days)`), compare two dates (`today - 2025-01-01` or `days until 2027-01-01`), and use phrases such as `3 days ago`, `in 2 weeks`, `3 weeks after Mar 20 2026`, or Chinese forms such as `3天后`.
- Currency exchange rates from the European Central Bank. If rates are missing or stale, Launcher fetches them once in that session and shows the result when they arrive. A failed update keeps the last usable rates; you can still refresh with *Refresh* or #kbd("Ctrl") + #kbd("R"). That shortcut is the default and can be changed in #link("/docs/launcher/settings")[Shortcuts]. Currency results show flags beside the codes. A rounded amount is marked `approx.` after the number. The rate and ECB date sit on two lines under the result.

Launcher picks the calculation type from what you type. Pin Math, Units, Currency, Date or Bits when you want the next input to stay in that type. #kbd("Ctrl") + #kbd("F") and #kbd("Ctrl") + #kbd("Shift") + #kbd("F") cycle forward and backward through the types, including automatic detection. Both are defaults and can be changed in #link("/docs/launcher/settings")[Shortcuts]. Pin a history entry and it is still pinned after you close Launcher and open it again.

#showcase("/showcase/launcher/launcher-calculator.svg", "Calculator reading one input as a date and another as math", caption: [The same scope reads a date expression and ordinary math. Pin a type to keep the next input in that kind.])

FP8 inspection remains deferred.
