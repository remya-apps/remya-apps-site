#import "/components.typ": *

#title[D-Bus 與檔案]

= D-Bus

- *介面*：工作階段匯流排（session bus）上的 `top.remya.Core1`，物件路徑為 `/top/remya/Core1`。
- *隨需啟動*：`$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` 會在需要時自動啟動 `remyad`。
- *systemd*：`$XDG_DATA_HOME/systemd/user/top.remya.core.service` 在 `graphical-session.target` 下啟用。
- *Google APIs*：`GoogleCalendar(request)` 與 `GoogleTasks(request)` 會為已連結帳號執行受限制的 HTTPS 請求；OAuth 權杖、日曆活動與工作內容絕不會透過 `Changed` 訊號廣播。
- *自動亮度*：`Get("auto-brightness")`，以及對 `auto-brightness.enabled`、`.source`、`.interval`、`.output:<output>` 與 `.reset` 的 `Set`。`.interval` 為 1 到 120 的整數分鐘。`Changed("auto-brightness", state)` 會發布更新。當最後一次寫入是自動的，硬體亮度觀測會包含 `automatic`。
- *介面語言*：`Get("interface")` 與 `Set("interface.language")`。`Changed("interface")` 會發布更新。預設為 `system`。

= 已安裝檔案

- `remyad`、`remya-core-update` 與 `remya` 安裝於 `$XDG_DATA_HOME/remya/remya_core/`，並建立 `~/.local/bin/remya` 符號連結。
- 設定檔儲存於 `$XDG_CONFIG_HOME/remya/`（見 #link("/docs/core/settings-model")[設定模型]）；應用程式結構定義檔位於 `$XDG_DATA_HOME/remya/apps/`。
- 選用的 Google 桌面 OAuth 用戶端憑證位於 `$XDG_CONFIG_HOME/remya/shared/google-oauth-client.json`（權限 `0600`）。更新權杖與已授權中繼資料儲存在使用者的 Secret Service 金鑰圈（`libsecret`）中。
- 快取、資料與狀態分別儲存於 `$XDG_CACHE_HOME/remya/core/`（包含 `google-avatar-*.png` 與 `google-calendar/`）、`$XDG_DATA_HOME/remya/core/`（包含下載的程式碼主題，位於 `code-themes/`）與 `$XDG_STATE_HOME/remya/core/`。
- 第一次寫入之後，共用的介面語言儲存於 `$XDG_CONFIG_HOME/remya/shared/interface.toml`。
- 自動亮度將 `auto-brightness.toml` 存放在 `$XDG_CONFIG_HOME/remya/system/` 底下。攝影機測量可能會短暫寫入 `$XDG_STATE_HOME/remya/core/` 底下的 `auto-brightness-camera.json`，並在還原攝影機後移除它。

= Hyprland 設定檔

Core 只會寫入 `$XDG_CONFIG_HOME/hypr/` 底下經文件規範的下列檔案，且若遇到無法通過嚴格解析的檔案將拒絕修改：

- `remya-settings/*.lua`
- `monitors.lua`
- `hyprsunset.conf`
- `hypridle.conf`
- `hyprpaper.conf`

= 選用背光控制器原始最小值

對於已驗證在原始亮度 `1` 時畫面依然清晰可見的內建螢幕面板，可在 `top.remya.core.service` 環境中設定 `REMYA_BACKLIGHT_RAW_ONE` 為標準化的 sysfs 控制器路徑（`readlink -f /sys/class/backlight/<controller>`）。其他控制器則會套用保守的 1% 原始亮度下限。

= 系統更新程式

- *套件安裝*：`/usr/lib/remya-core/remya-core-update`。
- *原始碼安裝*（`sudo python tool/install_system_updater.py`）：`/usr/local/libexec/remya-core-update`，搭配依使用者設定的 polkit 規則。

#note[
  Core 不會對拆分前的舊版整合式 Settings 套件執行自動遷移。確切的檔案路徑請參閱 #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[遷移現有設定]。
]
