#import "/components.typ": *

#title[Remy'a Core]

Remy'a Core 是每款 Remy'a 應用程式都需要的背景服務。只需安裝一次即可放心交給它：沒有需要手動開啟的視窗。它會隨您的桌面工作階段一同啟動，並在 #link("/docs/bar")[Bar]、#link("/docs/screen-capture")[Screen Capture]、#link("/docs/launcher")[Launcher] 與 #link("/docs/settings")[Settings] 之間持續同步您的主題、個人頭像與各項設定。

#warning[
  Core 目前處於 *Beta* 階段。請務必先安裝或更新 Core，再安裝或更新其他 Remy'a 應用程式。
]

= 為什麼需要 Core

每款 Remy'a 應用程式都是直接與 Core 通訊，而不是彼此直接相依。這讓您可以只安裝自己需要的應用程式：Bar 無需 Settings 即可運作、Screen Capture 無需 Bar 也能獨立執行，同時所有應用程式仍能共用同一套主題與偏好設定。

= Core 為您提供的功能

- *全域統一主題*：只要在任一款應用程式中更改 Material 主題或個人頭像，所有 Remy'a 應用程式都會同步套用。
- *共用字型、時間格式、語言與程式碼主題*：顯示、等寬與 Emoji 字型，12 小時制或 24 小時制、短日期、每週的第一天、介面語言，以及淺色與深色的語法醒目提示主題，會套用到每一款 Remy'a 應用程式，且不會改動其他程式。
- *共用的檔案圖示與預覽*：應用程式可以顯示相同的 Material 檔案圖示，以及文字、SVG 與點陣圖片的相同預覽。
- *自動亮度（選用）*：在每台支援的顯示器上跟隨光線。在您開啟之前，這項功能維持關閉。Core 使用光感測器或日光估算，只有在您選取攝影機時才會使用攝影機。攝影機讀數可以每 1 到 120 分鐘執行一次。被遮住的攝影機會暫停排程讀數。詳見 #link("/docs/core/automatic-brightness")[自動亮度]。
- *共用的 Google 帳號（選用）*：登入一次即可在 Remy'a 應用程式之間共用登入狀態、個人頭像同步、唯讀日曆快照與 Tasks，權杖安全地儲存在您的系統金鑰圈中。
- *不隨意更動您的桌面設定*：在您透過 Remy'a 應用程式實際操作某項設定（例如在 Settings 中開啟該設定頁面）之前，Core 不會修改任何桌面設定。若該設定之後在 Remy'a 之外變更，且 Core 能夠驗證新值，它會更新已儲存的副本，且不會把這次變更寫回桌面。若無法驗證該值，Core 會詢問您要保留哪一個。
- *安全的系統更新（選用）*：選用的更新輔助程式可讓 Remy'a 應用程式在詢問密碼後執行完整系統更新；它僅能執行這單一更新動作，無法執行任何其他指令。

= 下一步

前往 #link("/docs/core/install")[安裝 Core]，然後從 #link("/docs/start")[快速開始頁面] 挑選並安裝您需要的應用程式。選用的自動亮度記載於 #link("/docs/core/automatic-brightness")[自動亮度]。建置背景服務，以及重新載入記憶體檢查，分別在 #link("/docs/core/development")[開發] 與 #link("/docs/core/benchmark")[效能測試]。
