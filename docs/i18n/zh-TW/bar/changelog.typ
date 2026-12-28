#import "/components.typ": *

#title[更新日誌]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- *編輯模式*：按住任一膠囊 250 ms，或在快速設定中按下 *編輯方塊*。可在群組之間拖曳膠囊、拖曳整個群組、選擇哪個群組保持置中，或隱藏膠囊。快速設定膠囊無法隱藏。在同一模式中，可調整大小、重新排列、新增或移除快速設定方塊。當快速設定取得焦點時，#kbd("Ctrl") + #kbd("Z") 可復原，#kbd("Ctrl") + #kbd("Y") 可重做。方塊編輯會維持為草稿，直到按下 *完成* 或 #kbd("Escape")。關閉側邊欄會捨棄未儲存的方塊編輯。
- *語言*：介面遵循 Core 的共用語言（20 種語言）。*設定 → 語言*（`remya_bar --settings language`）會套用到每一款 Remy'a 應用程式。
- *Tasks*：*進行中*、*今天*、*即將到期* 與 *稍後*。即將到期範圍（3、7 或 14 天）之後到期的工作會出現在 *稍後*。
- *電池*：電源模式會顯示圖示。效能標籤為 *Perf*。配色會跟隨電量、省電模式或低電量，並使用與天氣卡片相同的色彩角色。
- *系統匣*：選單會保持精簡，過長時可以捲動。
- *AI 額度*：會在工作階段 PATH 之外尋找 `codexbar`，包含 Homebrew 與 `~/.local/bin`。
- 需要 Core `v0.7.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[版本說明]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- *置物架*：以 #kbd("Ctrl") + #kbd("V") 貼上剪貼簿圖片。可在預覽中編輯暫存文字，並開啟檔案所在位置。列上的按鈕不再需要連按兩下。
- *快速設定*：亮度滑桿上的圖示可開啟或關閉自動亮度。自動變更不會顯示亮度彈出視窗。
- *天氣*：隨天氣配色會跟隨狀況圖示。陰天與霧維持應用程式主題。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[版本說明]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *工作區*：將游標移到工作區上可預覽其中的視窗，並可將視窗拖曳到另一個工作區。
- *置物架*：空的置物架會保持精簡。有項目時，清單旁會顯示預覽，包含已醒目提示的程式碼與圖片。
- *天氣*：逐時圖表會在氣溫折線後方繪製降水量。
- *快速設定*：螢幕尺規方塊會在 #link("/docs/screen-capture")[Screen Capture] 0.6.0 或更新版本中開啟尺規。
- *升級*：若 Bar 設定已包含 `[actions]` 表格，請加入 `ruler = ""`，讓螢幕尺規方塊維持其預設指令。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[版本說明]

= v0.4.1 #release-date("2026-12-05") #badge("beta", "Beta")

- 修正快速設定的螢幕錄影與取色器方塊，以配合 Screen Capture v0.5.0。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[版本說明]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- *計時器*：倒數、鬧鐘與碼錶，附帶時間膠囊與面板，並可將計時器釘選在桌面上。
- *置物架*：檔案、文字與新下載項目。將項目拖到狀態列、在面板中貼上，或使用 `remya_bar shelf`。
- *指令*：`remya_bar timer`、`stopwatch` 與 `shelf` 會與已經在執行的狀態列通訊，不會另外啟動它。
- *時間與日期*：時鐘採用共用的 Remy'a 時間與日期格式。
- *AI 額度*：不再限制最多釘選三個供應商。若未釘選任何供應商，狀態列會顯示每一個追蹤中的供應商。額度偏低時，精簡膠囊會顯示最緊迫視窗的重設時間。
- *資源*：資源卡片關閉時，GPU 使用率歷史仍會持續填入。畫面上可見的小工具各自更新，系統指標只在畫面上有東西需要時才取樣。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[版本說明]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- *天氣*：新增天氣狀態列項目與預報面板，提供逐時與 7 天預報、已儲存地點、單位設定與隨天氣變化的配色。
- *時鐘卡片中的日曆與 Tasks*：新增唯讀 Google 日曆整合（支援月、週與議程檢視，附帶會議連結）與 Google Tasks 整合（*進行中*、*今天* 與 *即將到期* 檢視，支援標記完成與復原；完整編輯會在瀏覽器中開啟 Google Tasks）。
- *Google 帳號*：在 *設定 → 帳號* 中新增選用的 Google 帳號登入與個人頭像同步。
- *版面配置設定*：重新設計版面配置設定，支援逐列編排膠囊、即時膠囊預覽、依卡片設定懸停或點擊觸發，以及可自訂的系統卡片更新頻率與圖表歷史範圍。
- *通知*：重新設計分組通知歷史記錄與桌面提醒、新增左側或右側彈出視窗位置選項，以及可搭配「全部清除」一併清除重要通知的選項。
- *OSD 與螢幕調暗*：為音量與亮度彈出視窗滑桿新增滑鼠拖曳支援，並將軟體調暗套用範圍限定於所選輸出顯示器。
- *快速設定與螢幕鍵盤*：在快速設定中加入深色模式、飛航模式、省電模式、麥克風靜音與 #link("/docs/launcher")[Launcher] 剪貼簿工具，並在螢幕鍵盤加入 Launcher 的 *字元* 與 *剪貼簿* 按鈕。
- *破壞性變更*：隨著 Tasks 整合進時鐘卡片，以 `remya-bar.tasks-clock` 偏好設定取代原有的 `remya-bar.tasks`。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[版本說明]

= v0.2.1 #release-date("2026-11-18") #badge("beta", "Beta")

- 音量、靜音與亮度彈出視窗現在於應用程式全螢幕時也能正常顯示。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[版本說明]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 可選擇狀態列置於螢幕頂部或底部（*設定 → 版面配置*）。所有面板、選單、工具提示與彈出視窗皆會自動翻轉對應，並附帶切換動畫。
- 支援共用 Material 主題與個人頭像，且會在設定視窗開啟前完成套用。
- 狀態列、面板與設定視窗現在作為單一應用程式共同執行，且系統狀態折線圖在狀態列重建時會保留歷史資料。
- 改善顯示器重新連線後的恢復處理。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[版本說明]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 首個 Beta 版本，改建於 Remy'a Core `v0.1.0` 之上，具備獨立設定視窗與可回應系統事件的螢幕彈出視窗。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[版本說明]

= 開發預覽版

- *`v0.1.0-dev.20261111.0` (2026-11-11)*：通知歷史記錄支援跨重開機保存、新增 AI 用量項目與面板，以及顯示器中斷連線或電腦睡眠後的恢復支援。（#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[版本說明]）
- *`v0.1.0-dev.20261109.0` (2026-11-09)*：首個預覽版，支援在每台顯示器顯示狀態列，包含工作區、媒體、系統匣、時鐘、系統狀態、電池、NVIDIA GPU 狀態與快速設定。（#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[版本說明]）
