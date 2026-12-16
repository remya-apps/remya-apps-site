#import "/components.typ": *

#title[效能測試]

Core 有兩種不同的測量。重新載入檢查屬於 Core 本身。啟動與常駐檢查是 Bar、Launcher 與 Screen Capture 在每次發布時執行的共用程式碼。

= 重新載入記憶體

`benchmark/reload_memory.py` 尋找 `remyad` 每次重新載入都會持續增加的記憶體。每次重新載入都會成長的背景服務，不會出現在單一次閒置取樣裡。

這個腳本不會建置任何東西。請把它指向 `remyad` 與 `remya` 的發布建置（預設是 `target/release`）。每次執行都會在 `dbus-run-session` 裡、以暫時的家目錄啟動背景服務，因此不會讀寫您真實的設定。它先以一次 `remya reload` 暖機，從 `/proc/<pid>/smaps_rollup` 讀取 PSS、匿名 PSS 與檔案 PSS，接著重複 `remya reload` 並再次讀取。

預設是暖機之後再重新載入 3 次。PSS 成長達到 5120 KiB（5 MiB）時，這次執行即失敗。`--trend` 改為印出每次重新載入的序列，共 16 次，間隔 0.7 秒。`--json` 印出供比較用的樣本。

#raw("cargo build --release\npython benchmark/reload_memory.py --runs 3", block: true, lang: "fish")

這項檢查沒有附版本的結果檔。它是對照成長上限的通過或失敗，不是對外公布的閒置預算。GUI 應用程式會公布自己的結果。見 #link("/docs/bar/benchmark")[Bar]、#link("/docs/launcher/benchmark")[Launcher] 與 #link("/docs/screen-capture/benchmark")[Screen Capture]。

= 共用的啟動與常駐程式碼

`tool/benchmark/` 是那些應用程式引入的程式碼。它做兩件事：

- *啟動。* 會解析 Wayland 偵錯紀錄，直到應用程式的圖層表面已對應，且其 Flutter 子表面具有所設定尺寸的緩衝區。計時在處理程序啟動前開始，並在該次提交時停止。不包含合成器的呈現延遲。每種模式的第一次開啟會捨棄。回報的時間是接下來 10 次的中位數。
- *常駐。* 對於正在執行的 systemd 使用者單元，會加總主處理程序及其子處理程序的 PSS（若子處理程序拒絕被傾印，則改用常駐集大小）。CPU 是同一時間窗內 cgroup 的 `cpu.stat` 用量，換算後一個忙碌的核心為 100%。若單元在取樣中途重新啟動，這次執行即失敗。

每個應用程式的 `benchmark/run.py` 決定命令、systemd 單元、上限與摘要句子。該套件沒有通過的結果，就不會發布候選版本。方法與目前的數字在各應用程式的效能測試頁面。
