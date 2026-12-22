#import "/components.typ": *

#title[快速開始]

Remy'a Apps 是一套專為 Hyprland 打造、採用 Material Design 3 Expressive 設計的桌面應用程式套件。每個應用程式都能獨立安裝與運作，您可以自由挑選自己需要的工具。

= 應用程式一覽

- #link("/docs/bar")[*Bar*] — 整合工作區、媒體播放、系統監控、計時器、置物架、AI 用量、通知中心、螢幕音量與亮度 OSD 提示，以及快速設定面板的狀態列。
- #link("/docs/screen-capture")[*Screen Capture*] — 提供螢幕截圖（含自動或手動捲動截圖與目前螢幕）、離線文字辨識、QR 掃描、標註編輯器、附帶剪輯功能的螢幕錄影、螢幕取色器，以及螢幕尺規。
- #link("/docs/launcher")[*Launcher*] — 以鍵盤操作為核心的啟動器，可搜尋應用程式、檔案、網頁與已開啟視窗，並內建計算機（包含日期與貨幣）、Emoji 與符號，以及剪貼簿歷史記錄。
- #link("/docs/settings")[*Settings*] — 統整桌面系統設定的應用程式，同時提供一鍵前往已安裝的各款 Remy'a 應用程式專屬設定的入口。

每個應用程式同時都需要 *Remy'a Core*。您不需要像上方應用程式那樣另外挑選它：它是一個輕量級背景服務，在安裝任一款應用程式時便會一併安裝，負責在各應用程式之間同步您的主題、帳號與設定。詳情請參閱 #link("/docs/core")[Core]。

= 系統需求

- 64 位元（`x86_64`）電腦上的 Arch Linux、NixOS 或其他 Linux 發行版。
- Hyprland 桌面工作階段。
- 在 Arch Linux 上，需要 AUR 輔助工具（如 `paru` 或 `yay`）。在 NixOS 上，需要以 flake 為基礎的系統設定。在其他發行版上，則從可下載的發布封存檔安裝。

= 目前成熟度

#note[
  本套件仍在積極開發中，各應用程式的成熟度不盡相同。Core、Bar、Screen Capture 與 Launcher 目前為 *Beta* 階段；Settings 為 *Dev* 開發預覽版。使用過程中可能還會遇到不完善之處，且請務必先安裝或更新 Core，再安裝其他應用程式。
]

= 下一步

- 前往 #link("/docs/start/install")[安裝頁面] 取得您想使用的應用程式。
- 閱讀 #link("/docs/start/release-notes")[版本說明] 了解近期的變更內容。
