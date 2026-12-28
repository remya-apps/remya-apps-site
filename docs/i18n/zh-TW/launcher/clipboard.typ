#import "/components.typ": *

#title[剪貼簿歷史記錄]

按下 #kbd("Super") + #kbd("V")（見 #link("/docs/launcher/install#set-up-keyboard-bindings")[設定鍵盤快捷鍵]）、#kbd("Ctrl") + #kbd("6")，或輸入 `;` 即可瀏覽您複製過的所有內容。#kbd("Ctrl") + #kbd("6") 是預設值，可在 #link("/docs/launcher/settings")[快捷鍵] 中變更。只要背景輔助服務處於啟用狀態（見 #link("/docs/launcher/install")[安裝]），歷史記錄就會持續在背景運作。

= 保存內容與上限

- 預設最多保存 500 筆項目，保存期限 30 天。已釘選的項目永遠不會被自動清除。
- 文字與其他選取資料上限為 64 MiB。
- 圖片（PNG、JPEG、WebP、GIF、BMP）支援最高 2400 萬像素（24 MP）；超過 20 MB 的圖片僅保存縮圖。

您可在 #link("/docs/launcher/settings")[設定] 中調整保存上限或關閉歷史記錄功能。

= 隱私保護

- 來源應用程式標記為敏感（sensitive）的項目會被遮蔽隱藏，僅在記憶體中保留最多 45 秒，且絕不會寫入磁碟。
- 若 #link("/docs/core")[Remy'a Core] 未執行，剪貼簿歷史服務會暫停記錄與清理作業，直到 Core 恢復運作。

= 已知限制

Launcher 無法得知究竟是哪一個應用程式複製了某筆內容。因此，歷史項目不會標示來源應用程式名稱，也無法設定排除特定應用程式的剪貼簿內容。
