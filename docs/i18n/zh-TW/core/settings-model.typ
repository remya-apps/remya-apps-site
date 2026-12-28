#import "/components.typ": *

#title[設定模型]

= 分層架構

Core 將設定劃分為三個層級，確保安裝單一應用程式時絕不會暗自更動無關的桌面設定：

#table(
  columns: 3,
  table.header([層級], [擁有者], [持久化路徑]),
  [系統（System）], [功能 crate（`display`、`input`、`network`、`power`、`sound` 等）], [`$XDG_CONFIG_HOME/remya/system/`],
  [共用（Shared）], [Material 主題（`theme.toml`）、時間與日期格式（`formats.toml`）、介面語言（`interface.toml`）、字型清單（`typography.toml`）、程式碼主題（`code-theme.toml`）、桌布強調色（`accent.toml`）、AI 端點（`ai.toml`）、選用 Google OAuth 用戶端（`google-oauth-client.json`）], [`$XDG_CONFIG_HOME/remya/shared/`],
  [應用程式（App）], [位於 `remya/apps/<id>.json` 的個別應用程式註冊檔], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

= 按需納管（Managed on demand）

系統功能僅在其已儲存快照檔案存在時才會成為 *受管理（managed）* 狀態：例如在執行 `remya manage <feature>` 之後、在 Settings 中開啟該頁面之後，或在成功執行 `set` 或 `resolve` 之後。在此之前，`remyad` 只會觀察即時系統狀態，絕不在啟動時寫入 Hyprland 或系統設定檔。

當受管理的偏好設定在 Remy'a 之外變更，且 Core 能夠驗證新值時，它會在重新整理時更新已儲存的快照。這次更新不會寫回系統。待確認項目與寫入失敗會維持原狀。若已儲存的值與即時桌面仍然不一致，Core 會回報衝突，並等待明確的決定：`resolve <feature> system`（採用目前即時系統值）或 `resolve <feature> settings`（套用已儲存的設定值）。

會隨環境自然變動的數值一律跟隨即時系統狀態，不作強制覆寫：音量、靜音狀態、預設音訊裝置、Wi-Fi 無線電開關、VPN／熱點狀態、CUPS 列印佇列與開機自啟動項目。

= 自動亮度

自動亮度是系統設定，但不使用 Manage 與 Resolve。它預設關閉，在第一次成功的 Set 之前不會寫入任何內容；該次 Set 會建立 `auto-brightness.toml`。已學習的曲線存放在該檔案中。在 Settings 中開啟「顯示器」不會開啟它。

= 應用程式專屬偏好設定

應用程式會在 `$XDG_DATA_HOME/remya/apps/<id>.json` 註冊嚴格的 Draft 2020-12 JSON Schema。變更後的註冊檔會在下一次請求時讀取，因此升級不需要重新啟動 Core。Core 會提供：

- 以原子寫入方式驗證資料並拒絕 JSON `null` 值；
- 為每個值計算 SHA-256 修訂版本號（revision）；
- 支援 `Replace(id, json, revision)`，使並存的多個編輯視窗能夠偵測衝突，而不會靜默覆寫另一個視窗的變更。
