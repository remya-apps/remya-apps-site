#import "/components.typ": *

#title[設定]

您可以透過應用程式項目中的 *Settings* 動作開啟 Screen Capture 設定視窗，或執行以下指令：

#raw("remya_screen_capture --settings", block: true, lang: "fish")

#html.elem("h2", attrs: (id: "screenshots"))[截圖]

儲存截圖時使用的檔名。預設為 `Screenshot_{date}_{time}`。檔名也可以使用 `{year}`、`{month}`、`{day}`、`{hour}`、`{minute}`、`{second}`、`{width}` 與 `{height}`。檔名不可包含 `/`，且最多 200 個字元。

= 錄影

設定預設是否錄製系統音訊、麥克風與滑鼠游標。麥克風本身在錄影設定列中選擇。

= 取色器

- *取色後動作*：複製並開啟、僅複製或僅開啟。
- *色彩格式*：設定預設格式、可循環切換的格式清單，以及是否以大寫輸出。
- *歷史記錄*：要保留的已吸取色彩數量（0–128）。

= 文字辨識

- *辨識之後*：複製並顯示結果、僅複製，或開啟面板而不複製。
- *文字版面*：自動、逐行、段落或程式碼。自動會對等寬文字使用程式碼，其餘使用逐行。
- *還原程式碼符號*：在程式碼版面中，將連字與全形標點轉回 ASCII。
- *模型*：Fast、Balanced（預設）或 Accurate。模型會在需要時下載。
- *下載來源*：Hugging Face 或 ModelScope。若其中一個來源無法連線，會改用另一個。

= 啟動

選擇 *快速啟動*（預設）或 *隨需啟動*。快速啟動會在背景保持 Screen Capture 待命，使截圖與擷取覆蓋層能立即開啟。

= 語言

介面語言會透過 #link("/docs/core")[Remy'a Core] 與您的其他 Remy'a 應用程式共用。可從 20 種語言中選擇，或維持系統語言。這項選擇會套用到每一款 Remy'a 應用程式。

= 主題

Material 主題會透過 #link("/docs/core")[Remy'a Core] 與您的其他 Remy'a 應用程式保持同步。

#note[
  若已儲存的設定無效，Screen Capture 會在開始擷取前以視窗顯示問題。請修正該設定，然後再次執行相同指令。
]
