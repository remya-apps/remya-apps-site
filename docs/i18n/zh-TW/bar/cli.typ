#import "/components.typ": *

#title[命令列]

執行檔名稱為 `remya_bar`，安裝路徑位於 `~/.local/bin`。

= 指令與旗標

#table(
  columns: 2,
  table.header([指令], [行為]),
  [`remya_bar`], [在所有已連線的顯示器上啟動 Remy'a Bar，或喚起執行中的執行個體。],
  [`remya_bar --settings [page]`], [開啟獨立設定視窗，並可選擇直接跳轉至下方列出的特定頁面 ID。],
  [`remya_bar timer`], [列出倒數計時，或以一段時長（計時器）或一個鐘點（鬧鐘）新增一筆。`pause`、`resume`、`cancel`、`snooze`、`pin` 與 `wait` 用來控制正在執行的狀態列。],
  [`remya_bar stopwatch`], [開始、切換、記圈或重設碼錶。不加動詞時，印出它是否正在計時。],
  [`remya_bar shelf`], [列出暫存的檔案與文字。`add`、`copy`、`open`、`rm`、`clear`、`paste` 與 `show` 用來管理置物架。`paste` 會暫存檔案、文字或剪貼簿圖片。],
)

計時器、碼錶與置物架指令會與已經在執行的狀態列通訊，不會另外啟動它。若 Bar 未在執行，它們會以 "Remy'a Bar is not running" 結束。

= 設定頁面 ID

#table(
  columns: 2,
  table.header([頁面 ID], [對應頁面]),
  [`layout`], [版面配置],
  [`sidebar`], [快速設定方塊與選用的自訂指令],
  [`osd`], [螢幕顯示（OSD，包含最低 `hyprsunset` Gamma 值設定）],
  [`weather`], [天氣],
  [`calendar`], [日曆],
  [`notifications`], [通知],
  [`ai-ring`], [AI 用量圓環],
  [`tasks`], [Tasks],
  [`language`], [共用的介面語言],
  [`material-theme`], [共用 Material 主題（透過 Core 同步）],
  [`account`], [Google 帳號與共用個人頭像],
  [`formats`], [與其他 Remy'a 應用程式共用的時間與日期格式],
)

= D-Bus 快捷鍵訊號

Bar 會在工作階段匯流排（session bus）的物件路徑 `/top/remya/bar` 監聽介面 `top.remya.bar.Shortcuts` 的訊號。每個訊號皆須傳入 Hyprland 執行個體簽章（`$HYPRLAND_INSTANCE_SIGNATURE`）作為引數：

#table(
  columns: 2,
  table.header([訊號], [效果]),
  [`ToggleSidebar`], [切換快速設定側邊欄],
  [`VolumeUp` / `VolumeDown`], [調整音量並顯示 OSD 提示],
  [`VolumeMute`], [切換靜音並顯示 OSD 提示],
  [`BrightnessUp` / `BrightnessDown`], [調整亮度並顯示 OSD 提示],
)

範例：

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

可直接複製使用的 Hyprland 快捷鍵設定請參閱 #link("/docs/bar/install")[安裝與更新]。
