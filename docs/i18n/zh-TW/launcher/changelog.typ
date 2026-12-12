#import "/components.typ": *

#title[更新日誌]

= v0.2.0 #release-date("2026-12-05") #badge("beta", "Beta")

- 應用程式、檔案、書籤與瀏覽器歷史共用同一套排序，因此 *全部* 會把最相關的結果排在最前。
- 在結果上按右鍵可開啟其動作。
- 每種結果都有自己的圖示形狀。
- 符號與產生的 Emoji 目錄共用同一套搜尋。
- 複製字元或計算機答案時，若剪貼簿服務已儲存該複本，Launcher 會關閉。
- 需要 Remy'a Core `v0.4.0`。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[GitHub 版本說明]

= v0.1.1 #release-date("2026-11-27") #badge("beta", "Beta")

- 在常駐模式下，重新開啟 Launcher 後的第一個 #kbd("Esc")、#kbd("Enter") 或其他按鍵不再被捨棄。
- 仍基於 Remy'a Core `v0.3.0` 建置。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[GitHub 版本說明]

= v0.1.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 首個 Beta 版本，基於 Remy'a Core `v0.3.0` 建置。
- 支援可設定的常駐啟動模式（`--background` 與 `top.remya.launcher.gui.service`），可於設定中的 *啟動模式* 切換。
- 新增直接開啟字元模式的入口（`remya_launcher --characters` 與 #kbd("Ctrl") + #kbd("8")），並整合 *全部*、*Emoji* 與 *符號* 篩選器。
- 計算機新增化學計算支援：莫耳質量與濃度換算。
- 統一各作用域的快捷鍵與導覽操作（#kbd("Ctrl") + #kbd("1") 為全部、#kbd("Ctrl") + #kbd("2") 為應用程式、#kbd("Ctrl") + #kbd("8") 為字元；#kbd("Right") 用於補全檔案路徑與網址；#kbd("Tab") 用於循環切換網頁搜尋引擎）。
- 網頁歷史記錄的網站圖示（favicon）現在可跨工作階段保存。
- 檔案與網頁設定頁面改採統一的 Material Design 3 Expressive 選擇控制項。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[GitHub 版本說明]

= v0.1.0-dev.20261118.0 #release-date("2026-11-18") #badge("dev", "Dev")

- 首個有版號的開發預覽版。
- 「全部」與「應用程式」搜尋，以及「視窗」切換器。
- 檔案搜尋：依檔名與內容搜尋、即時預覽與快捷動作。
- 網頁搜尋：選用整合瀏覽器設定檔與搜尋引擎關鍵字。
- 計算機、離線 Emoji 18 與符號搜尋，以及剪貼簿歷史記錄。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[GitHub 版本說明]
