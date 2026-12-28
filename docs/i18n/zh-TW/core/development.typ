#import "/components.typ": *

#title[開發]

如何建置 Core，以及要執行哪些檢查。專案的各個部分在 #link("/docs/core/architecture")[架構]。兩項測量在 #link("/docs/core/benchmark")[效能測試]。

= 您要建置的內容

Core 是不含 Flutter 的背景服務，加上一支編譯好的 Dart 命令。`cargo build --release` 產生 `remyad` 與 `remya-core-update`。`fvm dart compile exe tool/remya_cli.dart` 產生 `remya`。發布封存檔包含這三個二進位檔、D-Bus 啟用範本、更新程式的 polkit 規則、授權條款與文件來源。它不包含 GUI。

應用程式依賴 `packages/` 裡的 Dart 套件：`remya_client`（不含 Flutter）、`remya_ui`（主題與設定控制項）與 `remya_file_icons`（檔案與資料夾圖示）。開發期間這些套件是路徑相依。已發布的應用程式會釘選一個 Core 標籤。

不要把單一應用程式的偏好設定邏輯放進背景服務。應用程式把自己的鍵值加到 `remya/apps/<id>.json` 註冊檔。

= 環境設定

- 來自 `rustup` 的 Rust，通道見 `rust-toolchain.toml`。
- FVM，Dart SDK 釘選於 `.fvmrc`，供 `remya` 與各套件使用。
- 一般使用者工作階段。背景服務不是 root。需要權限的工作經由獨立的更新程式進行，而且只在 Settings 完成一次授權之後。

以 `--debug-root <repo>` 啟動的偵錯執行會讀取 `<repo>/config/…`。一般執行使用 `$XDG_CONFIG_HOME/remya/`。

= NixOS

開發 shell、私人的 D-Bus 冒煙測試，以及在 Hyprland 虛擬機器裡把 Core 與各應用程式一起執行的方式，記載於 #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/nixos-debug.md")[NixOS 偵錯]。自動亮度可用 `python tests/auto_brightness_smoke.py` 檢查，它會在隔離的匯流排上使用假的感測器。

= 檢查

#raw("(cd packages/remya_client && fvm dart analyze)\n(cd packages/remya_ui && fvm flutter analyze)\n(cd packages/remya_file_icons && fvm flutter analyze && fvm flutter test)\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace", block: true, lang: "fish")

`python tool/check_source_length.py` 會在 Rust 或 Dart 檔案超過 800 行時提出警告。系統寫入測試使用隔離的 XDG 根目錄與隔離的 GSettings 狀態。它們不得編輯這台機器的 Hyprland 設定。

三個二進位檔、啟用檔與使用者單元的原始碼安裝，是從發布建置執行 `python tool/install.py`。選用的 Arch 更新程式是另外一個明確步驟：`sudo python tool/install_system_updater.py`。安裝或升級 Core 不會安裝任何 GUI。
