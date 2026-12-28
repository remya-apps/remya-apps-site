#import "/components.typ": *

#title[计算器]

按下 #kbd("Ctrl") + #kbd("5") 或输入 `=` 即可打开计算器。#kbd("Ctrl") + #kbd("5") 是默认值，可以在 #link("/docs/launcher/settings")[快捷键] 中更改。在默认的 *全部* 作用域中也会直接显示即时计算结果。所有计算均在您的设备本地执行。

- 日常数学运算，支持输入补全和历史计算结果记录。
- 带单位的数值计算，以及不同单位之间的换算。
- 化学计算：摩尔质量计算与浓度换算（提供化学式或摩尔质量），例如：
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- 不同进制、位宽与有/无符号整数表示。
- 查看数值在 FP32、FP16 或 BF16 浮点格式下的内存存储表示。
- 时区换算。
- 日期运算：加上或减去一段时间（`today + 2 weeks 3 days`），用括号分组（`today - (2 weeks + 3 days)`），比较两个日期（`today - 2025-01-01` 或 `days until 2027-01-01`），以及使用 `3 days ago`、`in 2 weeks`、`3 weeks after Mar 20 2026` 等短语，或 `3天后` 这样的中文写法。
- 来自欧洲央行（ECB）的货币汇率换算。如果汇率缺失或过期，Launcher 会在该会话中获取一次，并在到达后显示结果。更新失败时会保留上一次可用的汇率；您仍可用 *刷新* 或 #kbd("Ctrl") + #kbd("R") 刷新。该快捷键是默认值，可以在 #link("/docs/launcher/settings")[快捷键] 中更改。货币结果会在代码旁显示旗帜。四舍五入后的金额会在数字后标出 `approx.`。汇率与 ECB 日期分两行显示在结果下方。

Launcher 会根据您输入的内容选择计算类型。当您希望下一次输入保持在某一类型时，可以固定数学、单位、货币、日期或位运算。固定一条历史记录后，关闭再打开 Launcher，它仍然保持固定。

#showcase("/showcase/launcher/launcher-calculator.svg", "计算器把一条输入读作日期、把另一条读作数学运算", caption: [同一作用域既能读取日期表达式，也能读取普通数学运算。固定一种类型，即可让下一次输入保持在该类型。])

FP8 格式检查目前仍处于推迟状态。
