#import "/components.typ": *

#title[概覽]

Remy'a Launcher 是專為 Hyprland 打造、以鍵盤操作為核心的啟動器。單一搜尋框即可搜尋應用程式、檔案、瀏覽器書籤與歷史記錄，以及已開啟的視窗，同時兼具計算機、Emoji 挑選器與剪貼簿歷史記錄的功能。

#warning[
  Launcher 目前處於 *Beta* 階段。它需要搭配安裝 #link("/docs/core")[Remy'a Core]，且快捷鍵與部分操作細節仍可能持續演進。
]

#showcase("/showcase/launcher/launcher-all.svg", "混合應用程式、檔案與計算結果的 Launcher 搜尋", caption: [單一搜尋框會一起排序應用程式、檔案、頁面與計算結果。])

= 功能亮點

- *應用程式與視窗*：啟動應用程式、快速跳轉至已開啟的視窗，或在 Hyprland 視窗之間切換。
- *檔案搜尋*：依檔名或檔案內容進行搜尋，附帶共用的檔案圖示、即時預覽（包含 SVG 與點陣圖片）與快速動作。
- *網頁與書籤*：開啟 Firefox 與 Chromium 的書籤及瀏覽歷史（需主動啟用），或使用關鍵字直接進行網頁搜尋。
- *計算機*：數學運算、單位換算、化學計算、分組與口語日期、時區轉換與匯率換算，全程於本機運算。缺少或過期的匯率會在每個工作階段重新整理一次。可釘選計算類型，也可釘選歷史項目，讓它們在重新開啟 Launcher 後仍然保留。
- *字元（Emoji 與符號）*：收錄完整 Emoji 18.0（支援 7 種語言搜尋）與各式符號，完全支援離線搜尋，可依名稱尋找，包含日常名稱與 LaTeX 名稱。
- *剪貼簿歷史記錄*：自動保留您複製過的所有內容（包含圖片），並支援釘選項目。
- *選用的快速啟動*：將 Launcher 常駐於背景，按下快捷鍵即可瞬間顯示。
- *您的語言與快捷鍵*：介面遵循共用的 Remy'a 語言。桌面與應用程式內的快捷鍵可在設定中變更。下方的組合鍵是預設值。

所有功能皆可透過鍵盤直接操作：使用 #kbd("Ctrl") + #kbd("1")–#kbd("8") 或單一字元前綴即可切換搜尋範圍。以這些快捷鍵切換作用域時，會保留目前的查詢。

= 開始使用

+ 前往 #link("/docs/launcher/install")[安裝 Launcher]，並在 Hyprland 中 #link("/docs/launcher/install#set-up-keyboard-bindings")[設定鍵盤快捷鍵]。
+ 了解如何 #link("/docs/launcher/search")[搜尋與啟動]。
+ #link("/docs/launcher/benchmark")[效能測試] 會測量這個版本的兩種啟動模式與常駐記憶體。
