#import "/components.typ": *

#title[效能測試]

發布效能測試會確認已安裝的 Bar 在真實 Hyprland 工作階段中閒置時，記憶體與 CPU 用量維持在預算內。這個套件未通過就不會發布。README 的效能一行就是這項結果。

= 為什麼

Bar 會隨圖形工作階段啟動並持續執行，因此若某個版本在不知不覺中用掉更多記憶體或 CPU，就會在這裡顯現出來。這項檢查不計量彈出視窗動畫或第一次啟動。狀態列已經在執行，問題是您沒有使用它時的成本。

= 測量方式

Bar 儲存庫中的 `benchmark/run.py` 負責上限。取樣程式碼與其他 Remy'a 應用程式共用，位於 Remy'a Core 的 `tool/benchmark/`。腳本測量的是已安裝的發布命令 `~/.local/bin/remya_bar`，而不是偵錯建置。

- 它會先等待兩分鐘，讓第一次天氣、AI 用量與帳號重新整理完成。
- 接下來五分鐘會取樣狀態列及其子處理程序的比例集大小（PSS），以及 `top.remya.bar.service` cgroup 的 CPU 時間。
- 記憶體是 PSS 的中位數，單位為 MiB。拒絕被傾印的子處理程序會改用常駐集大小。
- CPU 是該時間窗內 cgroup 的平均值，以單一核心的百分比表示。100% 表示單一核心在整段時間內都忙碌。
- 任一數值超過上限時，這次執行即失敗。若服務在時間窗內重新啟動，這次執行會失敗，而不會回報混雜的樣本。

請在接上電源、您實際使用的 Hyprland 工作階段、平常的顯示器配置下執行，且不要同時進行建置或其他繁重工作。不要去動狀態列及其面板。只比較顯示器配置相同的執行結果。

#raw("python benchmark/run.py", block: true, lang: "fish")

`python benchmark/run.py --output result.json` 會寫出與發布時提交相同的紀錄。

= v0.5.0

2026-12-16 於配備 3 台顯示器的 Intel Core Ultra 7 255H 上測量。這次執行通過。

#table(
  columns: 4,
  table.header([指標], [結果], [上限], [說明]),
  [記憶體], [274 MiB], [375 MiB], [五分鐘閒置期間，狀態列及其子處理程序的 PSS 中位數。],
  [CPU], [單一核心的 5.6%], [16%], [同一時間窗內 `top.remya.bar.service` 的平均 CPU。],
)

常駐的狀態列在閒置時使用 274 MiB，以及單一 CPU 核心的 5.6%。

已提交的紀錄是 #link("https://github.com/remya-apps/remya-bar/blob/v0.5.0/benchmark/results/0.5.0.json")[`benchmark/results/0.5.0.json`]。其中包含所測量套件的 SHA-256，因此這個數字會與該封存檔綁在一起。

環境設定與其他檢查在 #link("/docs/bar/development")[開發] 頁面。
