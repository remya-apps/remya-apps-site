#import "/components.typ": *

#title[資料儲存位置]

Remy'a 遵循 XDG 基本目錄規範。系統僅採納絕對路徑的 XDG 環境變數；若變數為相對路徑，將自動退回至 `$HOME` 底下的預設路徑。

#table(
  columns: 2,
  table.header([用途], [預設位置]),
  [系統設定], [`~/.config/remya/system/`（自動亮度首次儲存後包含 `auto-brightness.toml`）],
  [共用主題、時間與日期格式、字型、強調色、Google 帳號與 AI 設定], [`~/.config/remya/shared/`],
  [應用程式偏好設定（由 Core 管理）], [`~/.config/remya/<app>/settings.toml`],
  [應用程式偏好設定註冊檔], [`~/.local/share/remya/apps/<id>.json`],
  [背景服務狀態與 SQLite 資料庫], [`~/.local/state/remya/`（攝影機測量還原攝影機期間，Core 可能短暫保留 `auto-brightness-camera.json`）],
  [快取（頭像、預覽圖、日曆）], [`~/.cache/remya/`],
)

= 常駐背景服務

下列服務在 `systemd` 使用者工作階段中執行，並綁定至 `graphical-session.target`：

- `top.remya.core.service` — Core 背景服務，同時提供 `top.remya.Core1` 工作階段 D-Bus 服務。
- `top.remya.bar.service` — Remy'a Bar。
- `top.remya.launcher.apps.service`、`top.remya.launcher.clipboard.service` 與 `top.remya.launcher.gui.service` — 分別為 Launcher 的應用程式索引、Wayland 剪貼簿歷史記錄與選用的常駐 GUI 服務。

請在安裝或升級任何應用程式前先安裝或升級 Core，以確保共用架構與 `top.remya.Core1` 介面維持相容。完整的設定模型與 API 請參閱 #link("/docs/core")[Core]。
