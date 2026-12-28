#import "/components.typ": *

#title[更新日誌]

= v0.8.0 #release-date("2026-12-28") #badge("beta", "Beta")

- 介面遵循共用的 Remy'a 語言。可從 20 種語言中選擇，或維持系統語言。語言設定頁會把這項選擇套用到每一款 Remy'a 應用程式。
- 擷取、錄影、編輯、OCR、尺規、命令列與已儲存的偏好設定行為與 `v0.7.1` 相同。
- 需要 Remy'a Core `v0.7.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[GitHub 版本說明]

= v0.7.1 #release-date("2026-12-26") #badge("beta", "Beta")

- 多顯示器上的擷取覆蓋層開啟得更快。
- 快速啟動會忽略閒置時發生的顯示器配置變更，因此下一次擷取仍能開始。
- 需要 Remy'a Core `v0.6.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[GitHub 版本說明]

= v0.7.0 #release-date("2026-12-22") #badge("beta", "Beta")

- 捲動截圖可以手動捲動。按 #kbd("M") 或選擇 *手動捲動*，捲動頁面，再選擇 *完成*。
- 自動捲動會讓指標不進入擷取畫面，在您使用指標時暫停，並讓您點擊滾輪應轉動的位置。
- 區域覆蓋層開啟更快。快速啟動在閒置時保留較少記憶體。
- 需要 Remy'a Core `v0.6.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[GitHub 版本說明]

= v0.6.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *螢幕尺規*：`remya_screen_capture ruler` 可測量距離與面積。它會吸附到鄰近邊緣，並在有縮放的顯示器上以邏輯像素或實體像素回報。
- 開始錄影前，可在錄影設定列中選擇麥克風。
- 截圖檔名遵循樣式。預設為 `Screenshot_{date}_{time}`。
- 標註編輯器新增聚光與圓角矩形。
- 若已儲存的設定無效，Screen Capture 會在開始擷取前回報。
- 需要 Remy'a Core `v0.5.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[GitHub 版本說明]

= v0.5.0 #release-date("2026-12-05") #badge("beta", "Beta")

- 文字與 QR 擷取模式可從區域或視窗複製辨識出的文字或解碼後的 QR 碼。文字辨識離線進行（PP-OCRv6），提供 Fast、Balanced 與 Accurate 模型。
- `remya_screen_capture screen` 擷取指標所在的螢幕並顯示結果列，不出現選取覆蓋層。
- 標註編輯器可從截圖取色，並以各字型自身的字體預覽字型。
- *破壞性變更*：擷取動作改為子指令。`remya_screen_capture --record` 現在是 `remya_screen_capture record`，`remya_screen_capture --color-picker` 現在是 `remya_screen_capture color`。請更新指令碼與 Hyprland 快捷鍵。`--settings [page]` 與 `--background` 維持不變。新指令：`window`、`text`、`qr` 與 `screen`（`region` 仍是預設）。
- 關閉擷取時會釋放其覆蓋層表面。
- 需要 Remy'a Core `v0.4.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[GitHub 版本說明]

= v0.4.2 #release-date("2026-11-28") #badge("beta", "Beta")

- 顯示器配置變更會取消進行中的截圖並釋放擷取鎖定。
- 關閉選取範圍時會在剪貼簿工作之前釋放鎖定，因此下一張截圖不會被擋住。
- 原生視窗變更會等到 GTK 繪製完成。
- 擷取後端啟動失敗後，截圖快捷鍵可以重試。
- 需要 Remy'a Core `v0.3.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[GitHub 版本說明]

= v0.4.1 #release-date("2026-11-27") #badge("beta", "Beta")

- 在常駐模式下，截圖快捷鍵可能顯示上一張截圖的選取範圍與動作按鈕。
- 需要 Remy'a Core `v0.3.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[GitHub 版本說明]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 透過 `top.remya.screen_capture.gui.service`（`--background`）提供選用的快速啟動模式（`resident-startup`，預設啟用），讓擷取覆蓋層立即彈出。
- 左鍵拖曳選取現在同時提供 *複製*（`Ctrl+C`）與 *編輯*（`Enter`）；右鍵拖曳選取與右鍵點擊則會開啟選取工具，支援 *掃描 QR 碼*（複製解碼文字並提供開啟 `http`/`https` 連結選項）。
- 更清晰的多螢幕輸出預覽、獨立的取色器模式，以及限制在起始顯示器內的區域拖曳操作。
- 區域選取模式下放大鏡旁顯示操作提示、覆蓋層取得焦點時立即回應 `Esc` 關閉、編輯器選取控點支援調整大小游標樣式、支援 Hyprland 具名工作區，並為停靠的錄影工具列新增手把。
- 設定介面改採來自 `remya_ui` 的統一 MD3E 選擇控制項（需要 Remy'a Core `v0.3.0`）。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[GitHub 版本說明]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 共用 Material 主題現在會在擷取、編輯器與設定視窗出現前套用完成。
- 更流暢的影像編輯操作，並在影片編輯器時間軸新增逐格步進與剪輯控點。
- 錄影工具列提供更清楚的音訊切換開關，工具列拖曳也更順暢。
- 輔助程式無回應時能更可靠地恢復。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[GitHub 版本說明]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 新增獨立設定視窗（`remya_screen_capture --settings`）；錄影與取色器偏好設定改由 Remy'a Core 管理。
- 擷取覆蓋層啟動時會立即凍結螢幕畫面。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[GitHub 版本說明]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- 首個 Beta 版本：支援區域、視窗與捲動截圖、標註編輯器、附帶即時繪圖的螢幕錄影、影片剪輯與匯出，以及取色器。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[GitHub 版本說明]
