#import "/components.typ": *

#title[更新日誌]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Remy'a 應用程式共用同一套介面語言。預設跟隨系統語言。選擇一種語言不會變更系統地區設定。缺少的翻譯會維持英文。
- 鍵盤快捷鍵可以在按下按鍵時執行，或在放開按鍵時執行。單獨的左或右 Super 鍵只允許作為放開快捷鍵。沒有放開旗標的既有快捷鍵會維持為按下快捷鍵。
- 自動亮度的攝影機讀數可以每 1 到 120 的整數分鐘執行一次。預設為 5。舊的 1、5、15 與 30 選項仍然有效。
- 昏暗的房間會立刻調暗：低於 1 lux 的第一次攝影機讀數會使用預設曲線，而不是維持目前亮度。
- 被遮住的攝影機會停止排程讀數，並維持亮度不變。暫停結束時（螢幕開啟、上蓋打開或喚醒），或再次開啟自動亮度時，讀數會恢復。已經關閉的隱私開關不會被啟動。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[版本說明]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- 自動亮度可以在每台支援的顯示器上跟隨光線。在您開啟之前，這項功能維持關閉。Core 使用環境光感測器或日光估算，只有在您選取攝影機時才會使用攝影機。
- 手動變更亮度後，該亮度會維持到光線變化為止。您可以重設已學習的亮度，也可以排除某台顯示器。
- 變更共用主題或外觀後，較不容易在另一次更新之後持續卡住。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[版本說明]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- 當受管理的系統偏好設定在 Remy'a 之外變更時，若 Core 能夠驗證新值，會在重新整理時更新已儲存的快照。這次更新不會寫回桌面。待確認項目與寫入失敗會維持原狀。
- 用於語法醒目提示的共用程式碼主題、共用的 Material 檔案圖示，以及包含 SVG 與更多點陣格式的圖片預覽。
- 變更後的應用程式註冊檔會在下一次請求時讀取。Core 不需要重新啟動。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[版本說明]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- 為 Remy'a 應用程式提供共用的時間與日期格式以及字型清單：12 小時制或 24 小時制、短日期、每週的第一天，以及顯示、等寬與 Emoji 字型。
- 設定搜尋會先排列完全相符的名稱與 ID，其次是前綴，再來是較寬鬆的相符項目。
- 鍵盤重複、Num Lock、隨鍵盤配置調整的快捷鍵，以及音效裝置的設定檔與連接埠。
- USB 安全金鑰：列出並刪除可發現的通行金鑰。單一應用程式的 Kiosk 工作階段，附帶巢狀預覽與選用的登入工作階段。
- 匯出與還原共用的 Material 主題，以及供 Remy'a 應用程式使用的共用檔案與文字預覽。
- 背景服務在重新載入後使用較少記憶體。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[版本說明]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 共用 Google 帳號服務：採用 PKCE S256 + OpenID Connect 桌面 OAuth 流程，權杖儲存於 Secret Service 金鑰圈（`libsecret`），支援選用的個人頭像同步、唯讀 Google 日曆快照以及 Google Tasks 讀寫功能。
- 透過 `hyprsunset` 實作依輸出螢幕隔離的顯示器調暗功能，並為已驗證在原始背光值 `1` 時仍清晰可見的面板新增選用環境變數 `REMYA_BACKLIGHT_RAW_ONE`。
- 在 `remya_ui` 中提供統一的 MD3E 選擇控制項（`SettingsSegmentedButton` 與 `SettingChoice`）。
- 新增 NixOS 開發環境 shell（`shell.nix`、`nix/flutter-shell.nix`）與除錯指南。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[版本說明]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 共用 Material 主題與個人頭像，可在任一款 Remy'a 應用程式中編輯並同步。
- 支援指定觸控螢幕所屬的顯示器。
- 顯示各磁碟區是否已加密（唯讀）。
- 提升穩定性：為等待憑證輸入加上逾時限制，且各應用程式在服務重連後會自動恢復即時更新訂閱。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[版本說明]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 從 Settings 獨立拆分出來的首個 Beta 版本：包含背景服務、`remya` 命令列工具、應用程式偏好設定儲存機制、謹慎的系統設定管理，以及選用的系統更新輔助程式。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[版本說明]
