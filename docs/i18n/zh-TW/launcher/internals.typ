#import "/components.typ": *

#title[設定與內部架構]

= 設定頁面

為 `remya_launcher --settings <page>` 註冊的頁面（同時顯示於 *Settings → Remy'a apps* 底下）：

#table(
  columns: 2,
  table.header([頁面 ID], [選項]),
  [`startup`], [啟動模式：*隨需啟動*（關閉即結束）或 *快速啟動*（常駐背景視窗）。],
  [`shortcuts`], [切換、剪貼簿與字元的桌面快捷鍵，以及應用程式內的快捷鍵覆寫。],
  [`language`], [共用的介面語言。同一項選擇會套用到每一款 Remy'a 應用程式。],
  [`clipboard`], [啟用歷史記錄、未釘選項目上限（1–5000）、保留天數（1–365）。],
  [`emoji`], [`Ctrl+Enter` 直接貼上至上一個 Hyprland 視窗；最近使用的 Emoji 清單。],
  [`files-search`], [搜尋根目錄與排除路徑。],
  [`files-history`], [外部歷史記錄來源（本機、XBEL、`zoxide`、`memy`）。],
  [`files-preview`], [預覽位元組上限。],
  [`files-actions`], [自訂編輯器、終端機與檔案管理員指令。],
  [`web`], [啟用的瀏覽器設定檔與預設搜尋引擎。],
  [`apps`、`hidden-apps`], [應用程式清單與隱藏的應用程式。],
  [`material-theme`], [透過 Core 同步的共用 Material 主題。],
)

= systemd 使用者服務

#table(
  columns: 2,
  table.header([單元], [用途]),
  [`top.remya.launcher.apps.service`], [背景已安裝應用程式索引。],
  [`top.remya.launcher.clipboard.service`], [Wayland 剪貼簿監聽服務（`remya-launcher-clipboard`）。],
  [`top.remya.launcher.gui.service`], [預熱的常駐 GUI（`--background`），實現即時切換顯示，由 `resident-startup` 偏好設定控制。],
)

= 剪貼簿背景服務

- *儲存位置*：位於 `$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3` 的 SQLite 資料庫。
- *上限*：預設保存 500 筆未釘選項目、保留 30 天（已釘選項目除外）；文字與一般選取上限 64 MiB；解碼圖片最高支援 24 MP（PNG、JPEG、WebP、GIF、BMP）；超過 20 MB 的圖片僅保存縮圖。
- *敏感項目*：於記憶體中遮蔽保留最多 45 秒，且絕不寫入磁碟。
- *原則同步*：透過 D-Bus（`top.remya.Core1`）從 Core 讀取設定；若 Core 無法連線或回傳無效設定，擷取與清理作業會自動暫停。
- *已知限制*：`wlr-data-control` 不會回報資料來源的應用程式，因此無法可靠地實作依應用程式標記或排除清單。

= 搜尋後端

- *檔案*：內容搜尋使用 `ripgrep`；*複製檔案* 動作使用 `wl-clipboard` 提供的 `wl-copy`。
- *網頁*：針對主動啟用的設定檔建立 Firefox 與 Chromium 瀏覽歷史及書籤的本機索引（含持久化網站圖示）。
- *計算機*：使用 `fend-core`，支援化學莫耳質量與濃度換算、分組與自然語言日期，以及在缺少或過期時於每個工作階段重新整理一次的 ECB 匯率。釘選的計算類型與已釘選的歷史項目會與歷史記錄一併儲存。
- *字元*：支援 7 種語言的離線 Emoji 18.0 資料。符號目錄以相同結構產生，並使用同一套搜尋。符號也會索引 Unicode NamesList 別名、Typst 與 Julia／LaTeX 名稱，以及精選的日常同義詞。完全相符的符號關鍵字會排在部分相符的 Emoji 之上。

= 相依套件

- *必要*：Remy'a Core `v0.7.0`、`gtk-layer-shell`、`inter-font`。
- *選用*：`ripgrep`、`wl-clipboard`。

= 技術架構

Flutter 3.50.2、Rust 2024、SQLite 與 gtk-layer-shell。採用 PolyForm Noncommercial 1.0.0 授權條款。

從原始碼建置請見 #link("/docs/launcher/development")[開發]。

原始碼：#link("https://github.com/remya-apps/remya-launcher")[remya-apps/remya-launcher]。
