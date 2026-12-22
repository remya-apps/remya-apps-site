#import "/components.typ": *

#title[設定與內部架構]

= 技術架構

Bar 使用 Flutter（3.47.9）與 Material Design 3 Expressive 打造，並結合 Rust（2024 edition）與 `gtk-layer-shell`。單一 Flutter 引擎即可驅動每台顯示器的狀態列、懸停／點擊浮動卡片（`BarPopup`）、工具提示以及獨立設定視窗。

每條狀態列都會在其所屬 GDK 顯示器的 `top` 或 `bottom` 邊緣保留 40 邏輯像素高的獨佔圖層空間。

= 檔案與服務

安裝程式會執行以下動作：

- 將程式套件放置於 `$XDG_DATA_HOME/remya/remya_bar/`；
- 將 `remya_bar` 加入 `~/.local/bin`；
- 在 `$XDG_DATA_HOME/remya/apps/remya-bar.json` 向 Core 註冊 Bar 的偏好設定結構（偏好設定透過 Core 以 `AppPreferences('remya-bar')` 讀取）；
- 在 `graphical-session.target` 下啟用使用者單元 `top.remya.bar.service`。

通知歷史記錄儲存於 SQLite 資料庫。置物架狀態位於 `$XDG_STATE_HOME/remya/bar/shelf.json`。貼上的圖片存放在旁邊的 `shelf-images/`，並在離開置物架且復原已無法還原它們之後移除。

= 相依套件

- *必要*：`gtk-layer-shell`（動態連結，LGPL）、`wayland`、`libxkbcommon`、`sqlite`、`inter-font`、`noto-fonts-cjk`、`networkmanager`、`bluez` 以及 Remy'a Core。
- *選用*：`nvidia-utils`（透過 NVML 使用 `libnvidia-ml.so.1` 以讀取 NVIDIA GPU 指標）與 `codexbar-cli`（`codexbar` 執行檔，用於顯示 AI 用量圓環）。

其他整合項目：媒體控制使用 MPRIS；系統匣採用原生 StatusNotifierItem（SNI）主機與 DBusMenu 用戶端實作；軟體調暗使用 `hyprsunset`；Google 日曆、Google Tasks 與 Google 個人頭像同步則使用 Core 的 Google OAuth 整合服務；快速設定可從亮度滑桿切換 Core 的自動亮度。

= 圖層命名空間與 CLI

通知面板與側邊欄分別使用 `top.remya.bar/notifications-panel` 與 `top.remya.bar/sidebar` 圖層命名空間；請停用 Hyprland 套用在它們身上的 `layersIn` 動畫（詳見 #link("/docs/bar/install")[安裝與更新]）。

命令列旗標、設定頁面 ID 與 D-Bus 快捷鍵訊號請參閱 #link("/docs/bar/cli")[命令列]。從原始碼建置請見 #link("/docs/bar/development")[開發]。
