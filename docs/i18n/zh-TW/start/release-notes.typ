#import "/components.typ": *

#title[版本說明]

全系列應用程式的發布紀錄，依最新版本排列。每個應用程式也都有各自的更新日誌：#link("/docs/core/changelog")[Core]、#link("/docs/bar/changelog")[Bar]、#link("/docs/screen-capture/changelog")[Screen Capture]、#link("/docs/launcher/changelog")[Launcher]、#link("/docs/settings/changelog")[Settings]。

= 2026-12-28

== Remy'a Screen Capture v0.8.0 #badge("beta", "Beta")

- 介面遵循共用的 Remy'a 語言。擷取、錄影與取色器的行為與 v0.7.1 相同。
- 需要 Core `v0.7.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

== Remy'a Launcher v0.5.0 #badge("beta", "Beta")

- 可自訂開啟 Launcher、剪貼簿歷史記錄與字元的桌面快捷鍵，以及 Launcher 內部使用的快捷鍵。
- 介面遵循共用的 Remy'a 語言。
- 需要 Core `v0.7.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[版本說明]、#link("/docs/launcher")[Launcher 文件]

== Remy'a Bar v0.7.0 #badge("beta", "Beta")

- 按住膠囊即可同時編輯狀態列與快速設定。拖曳膠囊與群組、選擇置中的群組，並復原或重做這些編輯。
- 介面遵循共用的 Remy'a 語言。即將到期範圍之後到期的工作會留在 *稍後* 區塊。
- 需要 Core `v0.7.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[版本說明]、#link("/docs/bar")[Bar 文件]

== Remy'a Core v0.7.0 #badge("beta", "Beta")

- Remy'a 應用程式共用同一套介面語言。在您選擇其他語言之前，它們會跟隨系統語言。
- 快捷鍵可以在您放開按鍵時執行，包含單獨的左或右 Super 鍵。
- 攝影機自動亮度可以每 1 到 120 分鐘測量一次。被遮住的攝影機會暫停這些讀數，昏暗的房間會立刻調暗。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[版本說明]、#link("/docs/core")[Core 文件]

= 2026-12-26

== Remy'a Screen Capture v0.7.1 #badge("beta", "Beta")

- 多顯示器上的擷取覆蓋層開啟得更快。
- 快速啟動會忽略閒置時的顯示器配置變更，因此下一次擷取仍能開始。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

= 2026-12-22

== Remy'a Screen Capture v0.7.0 #badge("beta", "Beta")

- 捲動截圖可以手動捲動。自動捲動會讓指標不進入畫面，並在您使用指標時暫停。
- 區域覆蓋層開啟更快，快速啟動在閒置時使用較少記憶體。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

== Remy'a Launcher v0.4.0 #badge("beta", "Beta")

- 分組與自然語言日期、匯率在缺少或過期時重新整理、切換作用域時保留搜尋查詢，以及可用日常名稱與 LaTeX 名稱尋找符號。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[版本說明]、#link("/docs/launcher")[Launcher 文件]

== Remy'a Bar v0.6.0 #badge("beta", "Beta")

- 將剪貼簿圖片貼到置物架、編輯暫存文字，以及開啟檔案所在位置。快速設定的亮度滑桿可以開啟或關閉自動亮度。
- 隨天氣配色會跟隨狀況圖示。陰天與霧維持應用程式主題。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[版本說明]、#link("/docs/bar")[Bar 文件]

== Remy'a Core v0.6.0 #badge("beta", "Beta")

- 自動亮度可以在每台支援的顯示器上跟隨光線。在您開啟之前，這項功能維持關閉。
- 主題與外觀更新較不容易持續卡住。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[版本說明]、#link("/docs/core")[Core 文件]

= 2026-12-16

== Remy'a Screen Capture v0.6.0 #badge("beta", "Beta")

- 以螢幕尺規測量距離與面積。錄影前可選擇麥克風、以樣式命名截圖檔案，並以聚光與圓角矩形進行標註。
- 無效的設定會在開始擷取前回報。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

== Remy'a Launcher v0.3.0 #badge("beta", "Beta")

- 日期運算、可釘選的計算類型，以及保持釘選的計算機歷史記錄。檔案結果使用共用圖示，並為 SVG 與點陣圖片提供預覽。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[版本說明]、#link("/docs/launcher")[Launcher 文件]

== Remy'a Bar v0.5.0 #badge("beta", "Beta")

- 從工作區膠囊預覽視窗，並將視窗拖曳到另一個工作區。置物架會顯示檔案預覽，逐時預報圖表會同時繪製降水量與氣溫。
- 安裝 Screen Capture 0.6.0 後，快速設定方塊可開啟螢幕尺規。若 Bar 設定已包含 `[actions]` 表格，請加入 `ruler = ""`。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[版本說明]、#link("/docs/bar")[Bar 文件]

== Remy'a Core v0.5.0 #badge("beta", "Beta")

- 受管理的快照會跟隨已驗證的系統變更，且不會把該變更寫回桌面。待確認項目與寫入失敗會維持原狀。
- 共用的程式碼主題、Material 檔案圖示與圖片預覽。變更後的應用程式註冊檔會在下一次請求時套用。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[版本說明]、#link("/docs/core")[Core 文件]

= 2026-12-14

== Remy'a Settings v0.1.0-dev.20261214.0 #badge("dev", "Dev")

- 淺色與深色的共用程式碼主題，以及已儲存設定與系統不一致時更簡潔的提示。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[版本說明]、#link("/docs/settings")[Settings 文件]

= 2026-12-05

== Remy'a Bar v0.4.1 #badge("beta", "Beta")

- 修正快速設定的螢幕錄影與取色器方塊，以配合 Screen Capture v0.5.0。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[版本說明]、#link("/docs/bar")[Bar 文件]

== Remy'a Screen Capture v0.5.0 #badge("beta", "Beta")

- 文字與 QR 擷取模式、直接截取指標所在的螢幕，以及標註編輯器內的取色。
- *破壞性變更*：`--record` 與 `--color-picker` 現在是子指令 `record` 與 `color`。請更新指令碼與 Hyprland 快捷鍵。`--settings` 與 `--background` 維持不變。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

== Remy'a Launcher v0.2.0 #badge("beta", "Beta")

- 應用程式、檔案、書籤與瀏覽器歷史共用同一套排序。在結果上按右鍵可使用其動作。符號與 Emoji 使用同一套搜尋。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[版本說明]、#link("/docs/launcher")[Launcher 文件]

== Remy'a Bar v0.4.0 #badge("beta", "Beta")

- 計時器、鬧鐘與碼錶，以及用來暫存檔案、文字與新下載項目的置物架。
- 針對正在執行的狀態列提供 `timer`、`stopwatch`、`shelf` 指令，共用的時間與日期格式，以及不再限制釘選的 AI 供應商數量。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[版本說明]、#link("/docs/bar")[Bar 文件]

== Remy'a Settings v0.1.0-dev.20261204.0 #badge("dev", "Dev")

- 通行金鑰與 Kiosk 頁面、共用的字型與時間偏好設定，以及搜尋中與頁面之間的鍵盤導覽。
- 音效裝置的設定檔與連接埠、AppImage 版本規則，以及更清楚的顯示器區段。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[版本說明]、#link("/docs/settings")[Settings 文件]

== Remy'a Core v0.4.0 #badge("beta", "Beta")

- 共用的字型與時間格式、會排序的設定搜尋、USB 安全金鑰通行金鑰，以及單一應用程式的 Kiosk 工作階段。
- 背景服務在重新載入後使用較少記憶體。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[版本說明]、#link("/docs/core")[Core 文件]

= 2026-11-28

== Remy'a Screen Capture v0.4.2 #badge("beta", "Beta")

- 顯示器配置變更或關閉選取範圍時會釋放擷取鎖定，讓下一張截圖可以開始。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

= 2026-11-27

== Remy'a Launcher v0.1.1 #badge("beta", "Beta")

- 在常駐模式下，重新開啟 Launcher 後的第一個按鍵不再被捨棄。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[版本說明]、#link("/docs/launcher")[Launcher 文件]

== Remy'a Screen Capture v0.4.1 #badge("beta", "Beta")

- 在常駐模式下，截圖快捷鍵可能顯示上一次的選取範圍與其動作按鈕。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

== Remy'a Screen Capture v0.4.0 #badge("beta", "Beta")

- 新增選用的常駐背景啟動模式（`--background`）與全新的 *啟動* 設定分頁。
- 更清晰的多螢幕輸出預覽、專屬的取色器模式、限制在單一顯示器內的區域拖曳（放大鏡旁附帶游標提示）、選取後的快速 *複製* / *編輯* / *掃描 QR 碼* 動作，以及可停靠的錄影工具列手把。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

== Remy'a Launcher v0.1.0 #badge("beta", "Beta")

- 從開發版正式進入 Beta，並提供預編譯與原始碼 AUR 套件（`remya-launcher-bin`、`remya-launcher`）。
- 支援可設定的常駐啟動服務（`top.remya.launcher.gui.service`）、直接開啟字元模式（`--characters`）、化學莫耳質量與濃度計算、持久化的網頁歷史記錄網站圖示（favicon），以及統一的 MD3E 設定控制項。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[版本說明]、#link("/docs/launcher")[Launcher 文件]

== Remy'a Bar v0.3.0 #badge("beta", "Beta")

- 新增天氣膠囊與預報面板、時鐘卡片內的唯讀 Google 日曆與 Google Tasks，以及選用的 Google 帳號與個人頭像同步功能。
- 重新設計以列為主體的版面配置設定、系統卡片更新率與歷史記錄選項、分組通知面板（含提醒側邊選擇與清除重要通知動作）、可拖曳的音量／亮度 OSD 滑桿（支援依輸出螢幕調整的調暗下限），以及快速設定與螢幕鍵盤前往 Launcher 的捷徑。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[版本說明]、#link("/docs/bar")[Bar 文件]

== Remy'a Settings v0.1.0-dev.20261126.0 #badge("dev", "Dev")

- 採用來自 `remya_ui` 的統一 MD3E 選擇控制項、將攝影機預覽相依套件與 Core `v0.3.0` 同步，並新增 NixOS 開發環境 shell 支援。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[版本說明]、#link("/docs/settings")[Settings 文件]

== Remy'a Core v0.3.0 #badge("beta", "Beta")

- 儲存於系統金鑰圈的共用 Google 帳號授權、Google 個人頭像同步，以及背景服務、D-Bus API 與 CLI 中的唯讀 Google 日曆與 Google Tasks 支援。
- 依輸出顯示器區分的螢幕調暗控制（含安全亮度下限），以及 `remya_ui` 中統一的 MD3E 選擇控制項。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[版本說明]、#link("/docs/core")[Core 文件]

= 2026-11-18

== Remy'a Bar v0.2.1 #badge("beta", "Beta")

- 音量、靜音與亮度 OSD 提示現在於應用程式全螢幕時也能正常顯示。
- 需要 Core `v0.2.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[版本說明]、#link("/docs/bar")[Bar 文件]

== Remy'a Screen Capture v0.3.0 #badge("beta", "Beta")

- 共用 Material 主題現在會在截圖、編輯器與設定視窗開啟前就套用完成。
- 更流暢的影像編輯體驗、影片編輯器支援逐格步進與剪輯、錄影控制列新增音訊開關、更流暢的工具列拖曳，以及防止截圖步驟卡死應用程式的逾時保護。
- 需要 Core `v0.2.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[版本說明]、#link("/docs/screen-capture")[Screen Capture 文件]

== Remy'a Launcher v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- 首個有版號的開發預覽版：支援應用程式搜尋、檔案搜尋（依檔名與內容，附帶預覽與常用動作）、網頁搜尋（選用整合瀏覽器書籤與歷史記錄）、視窗切換器、計算機、離線 Emoji（Emoji 18）與符號，以及剪貼簿歷史記錄。
- 需要 Core `v0.2.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[版本說明]、#link("/docs/launcher")[Launcher 文件]

== Remy'a Bar v0.2.0 #badge("beta", "Beta")

- 狀態列現在可配置於螢幕頂部或底部（*Bar 設定 → 版面配置*），並具備動畫過渡效果。
- 支援共用 Material 主題與個人頭像編輯、具備動畫效果的音量與亮度指示器，以及顯示器重新連線後的自動恢復。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[版本說明]、#link("/docs/bar")[Bar 文件]

== Remy'a Settings v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- 支援共用 Material 主題與個人頭像編輯、設定觸控螢幕對應的顯示器，以及唯讀檢視磁碟加密狀態。
- 更可靠地即時重新整理系統數值與應用程式圖示。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[版本說明]、#link("/docs/settings")[Settings 文件]

== Remy'a Core v0.2.0 #badge("beta", "Beta")

- 為所有應用程式提供共用的 Material 主題與個人頭像、觸控螢幕與顯示器對應、唯讀磁碟加密狀態、憑證提示逾時機制，以及應用程式自動重連功能。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[版本說明]、#link("/docs/core")[Core 文件]

= 2026-11-14

== Remy'a Screen Capture v0.2.0 #badge("beta", "Beta")

- 新增獨立的設定視窗，且開啟擷取覆蓋層時會凍結螢幕畫面。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[版本說明]

== Remy'a Bar v0.1.0 #badge("beta", "Beta")

- 首個 Beta 版本，改建於 Core 之上，擁有獨立設定視窗與系統事件螢幕 OSD 提示。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[版本說明]

== Remy'a Settings v0.1.0-dev.20261114.0 #badge("dev", "Dev")

- 基於 Core 重新打造：Settings 現在是隨時可關閉的輕量視窗，並會列出您已安裝的 Remy'a 應用程式。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[版本說明]

== Remy'a Core v0.1.0 #badge("beta", "Beta")

- 共用背景服務的首個 Beta 版本，內含 `remya` 命令列工具與系統更新輔助程式。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[版本說明]

= 2026-11-13

== Remy'a Screen Capture v0.1.0 #badge("beta", "Beta")

- 首個 Beta 版本：支援區域、視窗與捲動截圖、標註編輯器、附帶即時繪圖的螢幕錄影、影片剪輯與匯出，以及取色器。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[版本說明]

== Remy'a Settings v0.1.0-dev.20261113.0 #badge("dev", "Dev")

- 新增印表機管理、Hyprland 視窗規則與工作階段環境變數、螢幕提示位置設定，以及 Launcher 剪貼簿設定。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[版本說明]

= 2026-11-11

== Remy'a Bar v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- 新增可跨重新啟動保留的通知歷史記錄、CodexBar AI 用量圓環與卡片，以及顯示器變更或系統休眠後的恢復支援。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[版本說明]

== Remy'a Settings v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- 重新設計 AI 頁面、新增更多桌面與外觀及語言控制項，並提升主題包安裝的安全性。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[版本說明]

= 2026-11-09

== Remy'a Bar v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- 首個開發預覽版：支援多顯示器獨立狀態列，包含工作區、媒體、系統匣、時鐘、電源與資源卡片、NVIDIA GPU 狀態以及快速設定。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[版本說明]

== Remy'a Settings v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- 首個開發預覽版，涵蓋顯示器、背景圖片、電源、輸入裝置、主題與多工處理。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[版本說明]
