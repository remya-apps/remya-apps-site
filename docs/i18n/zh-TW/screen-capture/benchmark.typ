#import "/components.typ": *

#title[效能測試]

發布效能測試會測量區域覆蓋層開啟的速度，以及預熱處理程序在閒置時的成本。已安裝的套件未通過就不會發布。README 的效能一行就是這項結果。

= 為什麼

截圖快捷鍵只有在畫面上的內容改變之前就出現覆蓋層時才有用。Screen Capture 可以隨需啟動，也可以常駐。常駐處理程序也必須保持小巧，因為它要等待下一次快捷鍵。這項檢查會在每一台已連接的顯示器上開啟真實的區域覆蓋層。它不錄影，也不執行編輯器。

= 測量方式

Screen Capture 儲存庫中的 `benchmark/run.py` 負責上限。計時與取樣程式碼是共用的，位於 Remy'a Core 的 `tool/benchmark/`。腳本測量已安裝的 `~/.local/bin/remya_screen_capture`。

啟動時間是捨棄一次暖機之後，10 次開啟的中位數。計時在命令啟動前開始，並在每一台顯示器上的區域覆蓋層都以最終尺寸提交 Flutter 內容時停止。這個時刻來自 Wayland 協定紀錄，因此不包含合成器之後的呈現延遲。圖層只有在父層已對應、且 Flutter 子表面具有所設定尺寸的緩衝區之後才會計入。

- *隨需啟動* 會在關閉快速啟動的情況下執行 `remya_screen_capture region`。每次開啟都是新的處理程序。以 Escape 關閉。
- *常駐* 是開啟快速啟動後的同一條命令。由預熱處理程序回應。
- *記憶體* 是該預熱處理程序及其子處理程序在 60 秒閒置期間的 PSS 中位數，於三次開啟與關閉之後取得。
- *CPU* 是同一時間窗內 `top.remya.screen_capture.gui.service` cgroup 的平均 CPU，以單一核心的百分比表示。

執行過程會切換 `resident-startup`，並在結束時還原它與預熱單元。開始前請先關閉 Screen Capture。覆蓋層會開開關關數分鐘，請不要去動鍵盤與指標。

請在接上電源、平常的 Hyprland 工作階段、平常的顯示器配置下執行，且不要同時進行建置或其他繁重工作。只比較顯示器配置相同的執行結果。因為計時會等到每一個輸出都完成，不同的顯示器配置就是不同的測量。

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.7.0

2026-12-22 於配備 3 台顯示器的 Intel Core Ultra 7 255H 上測量。每項啟動數字都是 10 次開啟的中位數。這個版本的上限是 500 ms、100 MiB 與 1% CPU。

#table(
  columns: 4,
  table.header([指標], [結果], [上限], [說明]),
  [隨需啟動], [591 ms], [500 ms], [每次開啟都是新的處理程序，快速啟動關閉。],
  [常駐], [528 ms], [500 ms], [由預熱處理程序回應，涵蓋每一台顯示器。],
  [記憶體], [64 MiB], [100 MiB], [預熱應用程式在 60 秒閒置期間的 PSS 中位數。],
  [CPU], [單一核心的 0.1%], [1%], [該時間窗內預熱單元的平均 CPU。],
)

開啟快速啟動時，區域覆蓋層會在 528 ms 內開啟；閒置時維持 64 MiB 常駐，CPU 為單一核心的 0.1%。隨需啟動則為 591 ms。

已提交的紀錄是 #link("https://github.com/remya-apps/remya-screen-capture/blob/v0.7.0/benchmark/results/0.7.0.json")[`benchmark/results/0.7.0.json`]，包含每個樣本與套件的 SHA-256。

環境設定與其他檢查在 #link("/docs/screen-capture/development")[開發] 頁面。
