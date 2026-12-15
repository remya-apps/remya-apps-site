#import "/components.typ": *

#title[內部架構]

= 技術架構

Flutter 3.50.2、Rust 2024、PipeWire 與 GStreamer。UI 元件來自共用的 `remya_ui` 套件。

= 與 Core 的關係

Settings 是一個可隨時結束的 Flutter 處理程序。#link("/docs/core")[Remy'a Core]（`remyad`）負責系統狀態協調、驗證、權限提升與持久化儲存，因此關閉 Settings 即可釋放其 GUI 記憶體，且完全不會中斷任何背景服務。

- *由 Core 驅動的目錄*：Settings 透過 `top.remya.Core1` 工作階段 D-Bus 介面呼叫 `Get("catalog")`、`Get("page:<id>")` 與 `Search`，而非自行內建靜態頁面複本。
- *衝突處理*：當受管理功能的已儲存設定與即時系統回讀值不相符時，Settings 會同時呈現兩個數值，並透過 *Adopt system* 與 *Apply saved* 雙向解決衝突。
- *系統更新*：系統更新頁面會呼叫 Core 的高權限輔助程式 `remya-core-update`。

= Remy'a 應用程式目錄

應用程式列表會讀取以下路徑下以 JSON 檔案註冊的項目：

- `$XDG_DATA_HOME/remya/apps/*.json`
- `<XDG_DATA_DIRS>/remya/apps/*.json` — 例如系統套件的 `/usr/share/remya/apps/*.json`。

選取應用程式時會呼叫 `OpenApp`，進而啟動該應用程式的 `--settings` 視窗。Bar、Launcher 與 Screen Capture 各自管理自身的應用程式偏好設定。

= 系統整合

目前已實作的頁面背後對應下列系統元件：

#table(
  columns: 2,
  table.header([領域], [底層元件]),
  [夜覽模式], [`hyprsunset`],
  [閒置原則], [`hypridle`],
  [桌布], [`hyprpaper`],
  [網路], [NetworkManager],
  [攝影機預覽], [PipeWire、GStreamer 1.28+],
  [磁碟區加密狀態], [UDisks2（唯讀）],
  [印表機], [CUPS],
  [預設應用程式、開機自啟動], [MIME 關聯、XDG autostart 項目],
  [通行金鑰], [libfido2（USB FIDO2）。金鑰需要憑證管理、PIN，以及桌面對其 hidraw 裝置的存取權。],
  [Kiosk 預覽], [`cage`，於暫時的使用者工作階段中執行。],
  [檔案索引], [LocalSearch（Tracker 3 miner 設定）。],
  [共用字型與格式], [`remya/shared/typography.toml` 與 `formats.toml`。],
)

= 視窗

桌面項目名稱為 `top.remya.settings`（`gtk-launch top.remya.settings`）。Settings 會向視窗管理員請求 1280 × 720 邏輯像素的視窗大小（最小尺寸為 360 × 600），實際呈現受 Hyprland 平鋪規則影響。
