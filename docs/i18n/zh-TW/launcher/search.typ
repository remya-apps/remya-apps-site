#import "/components.typ": *

#title[搜尋與啟動]

Launcher 的搜尋範圍劃分為多個 *作用域（Scope）*。您可以使用 #kbd("Ctrl") 搭配數字鍵切換，或在輸入框開頭鍵入特定前綴字元，讓雙手無需離開主輸入鍵區。本頁的按鍵組合是預設值。除了 #kbd("Alt") + #kbd("1")–#kbd("9")、前綴字元、#kbd("Right") 補全與用於網頁搜尋引擎的 #kbd("Tab") 之外，您可以在 #link("/docs/launcher/settings")[快捷鍵] 中變更它們。

#table(
  columns: 3,
  table.header([作用域], [快捷鍵], [前綴字元]),
  [全部（預設）], [#kbd("Ctrl") + #kbd("1")], [—],
  [應用程式], [#kbd("Ctrl") + #kbd("2")], [—],
  [檔案], [#kbd("Ctrl") + #kbd("3")], [`/` 或 `~`],
  [網頁], [#kbd("Ctrl") + #kbd("4")], [`?`],
  [#link("/docs/launcher/calculator")[計算機]], [#kbd("Ctrl") + #kbd("5")], [`=`],
  [#link("/docs/launcher/clipboard")[剪貼簿]], [#kbd("Ctrl") + #kbd("6")], [`;`],
  [視窗], [#kbd("Ctrl") + #kbd("7")], [`#`],
  [#link("/docs/launcher/emoji")[字元（Emoji 與符號）]], [#kbd("Ctrl") + #kbd("8")], [`:`],
)

以 #kbd("Ctrl") 搭配數字鍵切換作用域時，會保留您已經輸入的內容。前綴字元仍會切換作用域，且不會留在輸入欄位中。

= 全部與應用程式

預設的 *全部* 作用域會搜尋已安裝的應用程式，並同時顯示即時計算結果、最多 3 筆符合的檔案、最多 3 筆網頁結果，也能直接開啟您輸入的網址。*應用程式* 作用域則專注搜尋已安裝的應用程式；若找不到符合項目，會根據本機套件中繼資料推薦可安裝的套件。

- #kbd("Enter") 啟動應用程式。
- #kbd("Ctrl") + #kbd("Right") 顯示該應用程式已開啟的視窗與額外動作。
- 您直接輸入的快速計算與網址會留在最上方。像 `3 days ago` 或 `today - (2 weeks + 3 days)` 這類明確的日期運算也會出現在那裡。像 `today` 或 `Mar 20` 這樣單獨的日期則不會。
- 在結果上按右鍵可開啟其動作。應用程式、檔案、網頁、計算機與剪貼簿列都有相同的選單。
- 在混合清單中，應用程式保留自己的圖示。檔案使用方形、網頁使用圓形、指令使用餅乾形。

= 檔案

- 依檔名搜尋，並可按 #kbd("Right") 自動補全路徑。
- #kbd("Ctrl") + #kbd("G") 切換為搜尋檔案內容。
- 使用如 `ext:md` 或 `in:~/Documents` 等篩選條件縮小搜尋結果。
- 可即時預覽選中的檔案（包含 SVG 與點陣圖片），並按 #kbd("Ctrl") + #kbd("K") 開啟動作選單。檔案與資料夾圖示來自共用的 Material 圖示集。
- 可選擇性納入 Launcher 自身的最近使用記錄、桌面環境的最近檔案清單、`zoxide` 或 `memy`。

#showcase("/showcase/launcher/launcher-files.svg", "檔案作用域在結果旁顯示預覽", caption: [檔案搜尋會在結果旁顯示預覽，包含圖片。])

= 網頁

- 搜尋 Firefox 與 Chromium 的書籤及瀏覽歷史，並跨工作階段保留網站圖示（favicon）。此功能預設關閉，需先至 #link("/docs/launcher/settings")[設定] 選擇要納入的瀏覽器設定檔。
- 按下 #kbd("Alt") + #kbd("1")–#kbd("6") 快速開啟常用網站。
- 輸入搜尋引擎關鍵字加一個空格（例如 `gh ` 代表 GitHub、`aw ` 代表 ArchWiki、`yt ` 代表 YouTube）。選取搜尋引擎後，按 #kbd("Tab") 可循環切換引擎，查詢為空時按 #kbd("Backspace") 則會移除該引擎標記。
- #kbd("Right") 接受網址自動補全，#kbd("Enter") 開啟輸入的網址或選取項目，#kbd("Ctrl") + #kbd("Enter") 則改為進行網頁搜尋。
- #kbd("Ctrl") + #kbd("K") 提供進階動作：以無痕／隱私視窗開啟、複製網址或 Markdown 連結、釘選或隱藏項目。

= 視窗

依視窗標題或應用程式名稱篩選目前開啟中的 Hyprland 視窗。

- #kbd("Enter") 切換焦點至該視窗。
- #kbd("Ctrl") + #kbd("Enter") 將該視窗移至您目前所在的工作區。
