#import "/components.typ": *

#title[CLI 參考]

`top.remya.Core1` 上的每個 D-Bus 方法都有對應的 `remya` 子指令。輸出格式為 UTF-8 JSON。

#table(
  columns: 2,
  table.header([指令], [用途]),
  [`remya get <key>`], [讀取 `theme`、`catalog`、`page:<id>`、`system`、`display`、`display-brightness`、`auto-brightness`、`display-gamma`、`night-light`、`hostname`、`date-time`、`network`、`proxy`、`airplane`、`bluetooth`、`sound`、`power`、`battery-saver`、`battery-history:<json>`、`cameras`、`account-information`、`google-account`、`passkeys`、`kiosk`、`formats`、`interface`、`typography`、`code-theme`、`search-index`、`storage`、`printers`、`cleanup`、`startup`、`background`、`accent`、`fonts`、`system-information`、`updates`、`about` 或 `<app-id>.<key>`。],
  [`remya get auto-brightness`], [讀取自動亮度設定、目前使用的光源、最近一次讀數，以及每台顯示器。],
  [`remya set auto-brightness.enabled <true|false>`], [開啟或關閉自動亮度。預設為關閉。],
  [`remya set auto-brightness.source <sensor|daylight|camera>`], [選擇光源。只有在選取攝影機時才會使用攝影機。],
  [`remya set auto-brightness.interval <1-120>`], [攝影機讀數之間的分鐘數。預設為 5。],
  [`remya set auto-brightness.output:<output> <true|false>`], [納入或略過一台顯示器。],
  [`remya set auto-brightness.reset reset`], [忘記已學習的亮度，並從目前亮度重新開始。],
  [`remya get interface`], [讀取共用的介面語言。預設為 `system`。],
  [`remya set interface.language <language>`], [設定 Remy'a 應用程式的語言：`system`，或 `en`、`zh-Hans`、`zh-Hant`、`ja`、`ko`、`de`、`fr`、`es`、`pt-BR`、`ru`、`it`、`pl`、`nl`、`tr`、`uk`、`cs`、`sv`、`id`、`vi` 或 `th`。不會變更系統地區設定。缺少的翻譯會維持英文。],
  [`remya highlight`], [以共用的程式碼主題為標準輸入的文字加上醒目提示。`--path`、`--language`、`--dark` 與 `--ansi` 分別指定檔案提示、語法、深色配色與終端機色彩。],
  [`remya set <id> <value|->`], [驗證、原子化持久化並套用系統、共用或應用程式設定（`-` 表示從 stdin 讀取數值）。包含 `google-account.connect`、`google-account.avatar-sync`、`google-account.disconnect` 與 `google-account.cancel`。],
  [`remya google-calendar <json|->`], [為已連結帳號讀取 Google 日曆與展開後的週期性活動（`-` 表示從 stdin 讀取 JSON）。],
  [`remya google-tasks <json|->`], [執行綁定帳號的 Google Tasks 操作（`-` 表示從 stdin 讀取 JSON）。],
  [`remya passkey-list <device-id>` / `remya passkey-delete <device-id> <id>`], [列出或刪除單一 USB 安全金鑰上可發現的通行金鑰。系統會提示輸入 PIN，且不會儲存 PIN。],
  [`remya get backup.configuration-export` / `remya theme-backup-preview <json|->` / `remya set backup.configuration-restore <json|->`], [匯出、檢視並還原共用的 Material 主題。],
  [`remya replace <app>.<key> <json|-> <rev>`], [對應用程式偏好設定進行帶修訂版本檢查的寫入（`-` 表示從 stdin 讀取 JSON）。],
  [`remya manage <feature>`], [擷取系統功能目前的即時快照並開始納管該功能。],
  [`remya resolve <feature> <source>`], [使用 `system` 或 `settings` 解決衝突（對於待確認的 `display` 模式變更則使用 `keep` 或 `revert`）。],
  [`remya install-appimage <path>`], [安裝 AppImage 並在 Settings 中顯示安裝進度。],
  [`remya list` / `remya search <query>`], [列出目錄控制項，或搜尋它們。每個詞都必須相符。完全相符的名稱與 ID 排在最前，其次是前綴，再來是較寬鬆的相符項目。],
  [`remya open [page]` / `remya open-app <id> [page]`], [開啟 Settings，或透過 `--settings [page]` 啟動指定應用程式的 `[Desktop Action settings]`。],
  [`remya watch [theme|all]`], [以 JSON 行串流輸出 `Changed` 訊號。],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [重新整理即時觀測狀態、重新啟動系統、關閉 Settings GUI，或關閉 `remyad`。],
)

`manage` 與 `resolve` 的詳細含義請參閱 #link("/docs/core/settings-model")[設定模型]。
