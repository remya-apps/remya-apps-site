#import "/components.typ": *

#title[設定與內部架構]

= 偏好設定

自 `v0.2.0` 起，錄影與取色器偏好設定儲存於 Remy'a Core 的 `AppPreferences('remya-screen-capture')`。設定視窗（`--settings [page]`）提供下列頁面：

#table(
  columns: 2,
  table.header([頁面 ID], [設定鍵值]),
  [`screenshot`], [儲存的檔名樣式（`fileName`，預設 `Screenshot_{date}_{time}`，最多 200 個字元，不可包含 `/`）。],
  [`recording`], [系統音訊、麥克風與滑鼠游標擷取的預設開關。輸入裝置在錄影設定列中選擇。],
  [`color-picker`], [取色後動作（`copyAndOpen`、`copyOnly`、`openOnly`）、預設格式、啟用的格式清單、大寫格式輸出、歷史記錄數量上限（0–128）。],
  [`text-recognition`], [動作（`copyAndShow`、`copyOnly`、`openOnly`）、版面（`auto`、`lines`、`paragraph`、`code`）、符號還原、模型（`tiny`、`small`、`medium`）與下載來源。],
  [`startup`], [啟動模式（`resident-startup` 布林值，預設 `true`），控制是否在背景維持 `top.remya.screen_capture.gui.service` 常駐預熱。],
  [`language`], [共用的介面語言（20 種語言，預設為系統語言）。這項選擇會透過 #link("/docs/core")[Remy'a Core] 套用到每一款 Remy'a 應用程式。],
  [`material-theme`], [透過 #link("/docs/core")[Remy'a Core] 同步的共用 Material 主題。],
)

= 擷取管線

- *啟動時凍結畫面*：每個輸出會透過 Wayland screencopy 擷取到共用記憶體；若整批失敗則改用 `grim`。畫面不經過 PNG 往返即可顯示，確保暫時性 UI 完整保留，並提供清晰的多螢幕輸出預覽。
- *捲動截圖*：透過 `zwlr_virtual_pointer_v1` 自動捲動，或在使用者捲動時觀察畫面。PNG 拼接在 Rust 中完成。僅懸停造成的變更與向後捲動不會重複附加。
- *QR 碼掃描*：在 Rust 中使用 `rqrr` 解碼 QR 碼。
- *文字辨識*：Rust `ocr` crate 中的離線 PP-OCRv6。Fast 涵蓋 49 種語言且不含日文。Balanced 與 Accurate 涵蓋 50 種語言。模型檔位於 `$XDG_DATA_HOME/remya-screen-capture/ocr`。
- *色彩取樣*：取色器的凍結畫面在 Rust 中解碼為 RGBA8。
- *螢幕錄影*：採用 GPU Screen Recorder 後端。麥克風音訊開啟時，設定列會列出麥克風輸入裝置。
- *螢幕尺規*：在單一輸出上吸附邊緣，並以邏輯像素（除以輸出縮放比例）或實體像素回報。
- *影片編輯器*：使用 `libmpv` 提供逐格精準預覽，並以 `ffmpeg` 進行剪輯與匯出。
- *剪貼簿*：透過 `wl-clipboard` 操作 Wayland 剪貼簿。

= 相依套件

#table(
  columns: 2,
  table.header([用途], [Arch 套件]),
  [截圖、剪貼簿、介面], [`grim`、`wl-clipboard`、`gtk-layer-shell`、`wayland`、`wayland-protocols`、`inter-font`、`fontconfig`],
  [螢幕錄影與影片編輯器], [`gpu-screen-recorder`、`ffmpeg`、`mpv`、`libepoxy`],
)

= 背景服務

選用的 `top.remya.screen_capture.gui.service` 使用者單元會在背景維持一個預熱處理程序（`--background`），使覆蓋層能瞬間開啟。此服務預設啟用，並遵循 `startup` 設定頁面中的 `resident-startup` 偏好設定。

= 技術架構

Flutter 3.50.2、Rust 2024、GPU Screen Recorder、libmpv 與 FFmpeg。採用 PolyForm Noncommercial 1.0.0 授權條款。

從原始碼建置（包含重新產生橋接程式碼）請見 #link("/docs/screen-capture/development")[開發]。

原始碼：#link("https://github.com/remya-apps/remya-screen-capture")[remya-apps/remya-screen-capture]。
