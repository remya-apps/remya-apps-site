#import "/components.typ": *

#title[更新日誌]

= v0.5.0 #release-date("2026-12-28") #badge("beta", "Beta")

- 開啟 Launcher、剪貼簿歷史記錄與字元的全域快捷鍵可在設定中變更。單獨輕點 Super 會記錄為放開快捷鍵。Launcher 本身不會安裝這些綁定。
- Launcher 內部使用的快捷鍵可以變更、清除或重設。先前的組合鍵仍是預設值。#kbd("Alt") + #kbd("1")–#kbd("9")、作用域前綴、#kbd("Right") 補全與用於網頁搜尋引擎的 #kbd("Tab") 維持固定。
- 介面遵循共用的 Remy'a 語言。語言頁會寫入該共用選擇，因此會套用到每一款 Remy'a 應用程式。
- 俄文與烏克蘭文的剪貼簿上限提示，會對 1 與 21 這類數量使用正確的複數形式。
- 需要 Remy'a Core `v0.7.0`。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub 版本說明]

= v0.4.0 #release-date("2026-12-22") #badge("beta", "Beta")

- 計算機接受分組與自然語言日期，包含括號、月份名稱、如 `3 days ago` 與 `in 2 weeks` 的片語，以及中文寫法。當查詢明顯是日期運算時，*全部* 也會顯示相同的解讀。
- 缺少或過期的匯率會在每個工作階段重新整理一次。貨幣結果會顯示旗幟、在四捨五入後的金額後加上 `approx.`，並將匯率與 ECB 日期列成兩行。若更新失敗，重新整理仍可使用。
- 以 #kbd("Ctrl") 搭配數字鍵切換作用域時，會保留目前的查詢。
- 符號可用日常名稱與 LaTeX 指令尋找，例如 ∈ 可用 `in`、`belong to` 或 `\in`。完全相符的符號名稱會排在僅包含該詞的 Emoji 之上。
- 需要 Remy'a Core `v0.6.0`。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[GitHub 版本說明]

= v0.3.0 #release-date("2026-12-16") #badge("beta", "Beta")

- 日期運算：加減一段時間、比較兩個日期，以及在時區之間轉換時間。
- 可釘選計算類型（數學、單位、貨幣、日期或位元），讓下一筆輸入維持在該類型。已釘選的歷史項目在關閉並再次開啟 Launcher 後仍保持釘選。
- 檔案結果使用共用的 Material 檔案圖示。預覽包含 SVG 與點陣圖片。
- 需要 Remy'a Core `v0.5.0`。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[GitHub 版本說明]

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
