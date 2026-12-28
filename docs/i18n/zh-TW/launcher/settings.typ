#import "/components.typ": *

#title[設定]

可從 *Settings → Remy'a apps* 開啟 Launcher 設定，或執行以下指令：

#raw("remya_launcher --settings", block: true, lang: "fish")

= 啟動

選擇 *隨需啟動*（關閉視窗即結束，預設）或 *快速啟動*（透過 `top.remya.launcher.gui.service` 讓 Launcher 常駐於背景，按下快捷鍵可瞬間開啟）。

= 快捷鍵

變更開啟 Launcher、剪貼簿歷史記錄與字元的桌面快捷鍵，以及 Launcher 內部使用的快捷鍵。桌面快捷鍵會透過 Remy'a Core 儲存。單獨輕點 Super 是放開快捷鍵。若儲存的桌面快捷鍵已被另一個動作使用，該動作會被關閉。應用程式內的快捷鍵可以清除或重設；指派其中一個會清除同一作用域中的另一個快捷鍵。#kbd("Alt") + #kbd("1")–#kbd("9") 維持保留。

= 語言

選擇每一款 Remy'a 應用程式共用的介面語言，或維持系統語言。這項選擇不會變更系統地區設定。

= 剪貼簿

開啟或關閉剪貼簿歷史記錄、設定未釘選項目的保留數量上限（1–5000）以及保留天數（1–365）。

= Emoji

開啟 #kbd("Ctrl") + #kbd("Enter") 直接貼上至上一個視窗的功能，並管理最近使用的 Emoji 清單。

= 檔案

- *搜尋*：設定要搜尋的資料夾以及要排除的路徑。
- *歷史記錄*：檔案歷史記錄是否影響搜尋（預設開啟）、Launcher 是否記錄您開啟的項目，以及要讀取哪些其他工具（檔案預設為 `memy`、資料夾預設為 `zoxide`）。除非您變更寫入模式，否則其他工具的資料僅供讀取。您也可以設定 Launcher 自身歷史記錄的保留時間，或將其清除。
- *預覽*：設定檔案預覽時載入的資料量上限。
- *動作*：自訂開啟編輯器、終端機與檔案管理員的指令。

= 更多設定頁面

- *網頁*：設定要納入的瀏覽器設定檔以及預設搜尋引擎。
- *應用程式* 與 *隱藏的應用程式*：管理哪些應用程式會出現在搜尋結果中。
- *主題*：透過 #link("/docs/core")[Remy'a Core] 與其他 Remy'a 應用程式共用的 Material 主題。

您也可以透過 `remya_launcher --settings <page>` 直接開啟指定頁面，例如 `startup`、`shortcuts`、`language`、`clipboard`、`emoji`、`files-search`、`files-history`、`files-preview`、`files-actions`、`web`、`apps`、`hidden-apps` 或 `material-theme`。
