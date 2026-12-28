#import "/components.typ": *

#title[計算機]

按下 #kbd("Ctrl") + #kbd("5") 或輸入 `=` 即可開啟計算機。#kbd("Ctrl") + #kbd("5") 是預設值，可在 #link("/docs/launcher/settings")[快捷鍵] 中變更。在預設的 *全部* 作用域中也會直接顯示快速計算結果。所有計算均於您的電腦本機執行。

- 日常數學運算，支援自動補全與過去計算結果的歷史記錄。
- 帶單位的數值運算與單位換算。
- 化學計算：莫耳質量與濃度換算（提供化學式或莫耳質量即可），例如：
  - `molar mass H₂O`
  - `2 mmol to mg using NaCl`
  - `372.45 pmol/L to pg/mL using 272.38 g/mol`
- 不同進位制、位元寬度與有號／無號整數的表示與轉換。
- 檢視數值在 FP32、FP16 或 BF16 浮點格式下的儲存方式。
- 時區轉換。
- 日期運算：加減一段時間（`today + 2 weeks 3 days`）、以括號分組（`today - (2 weeks + 3 days)`）、比較兩個日期（`today - 2025-01-01` 或 `days until 2027-01-01`），以及使用如 `3 days ago`、`in 2 weeks`、`3 weeks after Mar 20 2026` 等片語，或如 `3天后` 的中文寫法。
- 來自歐洲中央銀行（ECB）的貨幣匯率換算。若匯率缺少或過期，Launcher 會在該工作階段擷取一次，並在匯率到達時顯示結果。更新失敗時會保留最後可用的匯率；您仍可用 *重新整理* 或 #kbd("Ctrl") + #kbd("R") 重新整理。該快捷鍵是預設值，可在 #link("/docs/launcher/settings")[快捷鍵] 中變更。貨幣結果會在代碼旁顯示旗幟。四捨五入後的金額會在數字後標示 `approx.`。匯率與 ECB 日期會列在結果下方的兩行。

Launcher 會依您輸入的內容選擇計算類型。若希望下一筆輸入維持在同一類型，可釘選數學、單位、貨幣、日期或位元。釘選一筆歷史項目後，即使關閉再重新開啟 Launcher，它仍會保持釘選。

#showcase("/showcase/launcher/launcher-calculator.svg", "計算機將一筆輸入解讀為日期、另一筆解讀為數學", caption: [同一個作用域可以讀取日期算式與一般數學。釘選類型可讓下一筆輸入維持在該種類。])

FP8 格式檢視目前仍暫緩實作。
