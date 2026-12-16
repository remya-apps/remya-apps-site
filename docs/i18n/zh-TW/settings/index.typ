#import "/components.typ": *

#title[Remy'a Settings]

Remy'a Settings 是專為 Hyprland 桌面環境打造、採用 Material Design 3 Expressive 設計的系統設定應用程式。它將顯示器、音效、電源、裝置、網路與外觀等設定匯集在單一視窗中，同時也是開啟每一款已安裝 Remy'a 應用程式專屬設定的統一入口。

#warning[
  Settings 目前處於 *早期開發預覽*（`Dev`）階段。此版本中的頁面皆已實作。當這台電腦的硬體、服務或權限無法使用某項控制項時，該控制項會保持停用。
]

= 您可以做的事

- 跨 13 個分類調整系統設定：顯示器與夜覽模式、音效裝置與各應用程式獨立音量、電池與省電模式、藍牙與輸入裝置、Wi-Fi 與 VPN、桌布、主題與字型、預設應用程式、時間與語言，以及系統更新。
- 在帳號中，可設定只執行單一應用程式的 Kiosk 工作階段。在隱私與安全中，可管理 USB 安全金鑰上的通行金鑰，並選擇要建立索引的資料夾。
- 在色彩與主題中，可選擇 Remy'a 應用程式使用的顯示、等寬與 Emoji 字型，以及它們用於語法醒目提示的淺色與深色程式碼主題。在語言與地區中，可選擇它們的時間格式、短日期與每週的第一天。
- 透過單一搜尋框搜尋所有設定項目。
- 挑選共用的 Material 主題與個人頭像，讓其他 Remy'a 應用程式同步套用。
- 從同一份清單開啟每個已安裝的 Remy'a 應用程式專屬設定視窗。

Settings 本身是一個輕量視窗：關閉它絕對不會停止任何在背景執行的服務。您的所有變更皆由與每款 Remy'a 應用程式一同安裝的共用背景服務 #link("/docs/core")[Remy'a Core] 負責保存。

= 深入了解

- #link("/docs/settings/install")[安裝與更新]
- #link("/docs/settings/using-settings")[使用 Settings] — 所有分類與目前可用功能一覽
- #link("/docs/settings/changelog")[更新日誌]
- #link("/docs/settings/whats-next")[後續規劃]
- #link("/docs/settings/development")[開發]，說明儲存庫配置與要執行的檢查
