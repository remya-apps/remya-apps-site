#import "/components.typ": *

#title[命令列]

執行檔名稱為 `remya_screen_capture`，安裝路徑位於 `~/.local/bin`。擷取動作是子指令。未指定指令時，Screen Capture 會開啟區域模式。`--record`、`--color-picker` 與 `--mode color` 已不再接受。

#table(
  columns: 2,
  table.header([指令], [動作]),
  [`remya_screen_capture` / `region`], [開啟區域覆蓋層。按住左鍵拖曳，再選擇複製、編輯或捲動。捲動可以是自動或手動。點擊則複製整個螢幕。],
  [`remya_screen_capture window`], [以視窗模式開啟覆蓋層。],
  [`remya_screen_capture text`], [選取區域並複製其中的文字，或點擊一個視窗。],
  [`remya_screen_capture qr`], [選取區域並掃描其中的 QR 碼，或點擊一個視窗。],
  [`remya_screen_capture screen`], [擷取指標所在的螢幕並顯示結果列。沒有選取覆蓋層。],
  [`remya_screen_capture record`], [開啟錄影區域設定，或切換停止目前進行中的錄影工作階段。],
  [`remya_screen_capture color`], [直接以取色器模式啟動。],
  [`remya_screen_capture ruler`], [在指標所在的螢幕上測量距離與面積。],
  [`remya_screen_capture --settings [page]`], [開啟設定視窗，並可選填頁面 ID：`recording`、`color-picker`、`text-recognition`、`screenshot`、`startup`、`language` 或 `material-theme`。],
  [`remya_screen_capture --background`], [啟動常駐預熱處理程序，供啟用快速啟動時的 `top.remya.screen_capture.gui.service` 使用。],
)

`--background` 不能與指令或 `--settings` 併用。未知的指令或設定頁面會以狀態碼 64 結束。
