#import "/components.typ": *

#title[架構]

Core 是 Hyprland 上每一款 Remy'a 應用程式共用的後端（Rust 2024、D-Bus、Dart CLI）。每個應用程式皆直接與位於 `/top/remya/Core1` 的版本化工作階段 D-Bus API `top.remya.Core1` 通訊，而非依賴另一個 GUI 應用程式。這使 Bar、Screen Capture、Launcher 與 Settings 保持鬆散耦合、互不牽制。

#warning[
  Core 目前處於 Beta 階段。版本之間介面與設定鍵值仍有可能變動。
]

= 組成元件

- *`remyad`*：常駐執行的 Rust 背景服務（不含 Flutter）。在 `graphical-session.target` 下由 `top.remya.core.service` 啟動，或透過 D-Bus 隨需啟用（`top.remya.Core1.service`）。
- *`remya`*：以 Dart 編譯的命令列介面，與 `top.remya.Core1` 具備完整對等的操作能力。詳見 #link("/docs/core/cli")[CLI 參考]。
- *`remya-core-update`*：專責的 root 權限更新程式（`upgrade [--include-held]`）。僅透過 `pkexec` 執行單一固定的 `pacman -Syu` 指令，不開放執行任意指令或安裝指定套件。
- *用戶端套件*：`packages/remya_client`（純 Dart D-Bus 用戶端）、`packages/remya_ui`（共用的 Material 主題控制器、品牌識別資產、帳號與頭像控制項、檔案與圖片預覽，以及共用的設定控制項），以及 `packages/remya_file_icons`（共用的 Material 檔案與資料夾圖示）。
- *自動亮度*：`remyad` 可以依光感測器、日光估算，或您選取的攝影機調整硬體亮度。它預設為停用。

Core 亦負責持久化儲存共用的 Material 主題。設定儲存方式請參閱 #link("/docs/core/settings-model")[設定模型]，檔案路徑請參閱 #link("/docs/core/dbus-and-files")[D-Bus 與檔案]。
