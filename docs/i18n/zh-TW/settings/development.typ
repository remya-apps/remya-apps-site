#import "/components.typ": *

#title[開發]

Settings 儲存庫如何組成，以及要執行哪些檢查。視窗在執行期的行為在 #link("/docs/settings/internals")[內部架構]。旗標在 #link("/docs/settings/cli")[命令列]。

= 這個處理程序是什麼

Settings 是 #link("/docs/core")[Remy'a Core] 的可隨時結束 Flutter 用戶端。關閉視窗會結束處理程序並釋放引擎，不會停止 `remyad`。導覽來自 `Get("catalog")`，頁面內容來自 `Get("page:<id>")`，搜尋來自 Core 的 `Search`。Settings 不保留自己的目錄複本。

處理程序內唯一的 Rust 是 `lib/src/rust/camera_preview/` 下的攝影機預覽包裝，透過 `flutter_rust_bridge` 2.13.0 連接。產生的程式碼在 `lib/src/rust/camera_bridge/`，會重新產生，不會手動編輯。其餘一切（包含系統寫入）都留在 Core。來自 Bar 或其他以讀取為主的用戶端的請求，不應成為出現授權提示的原因。提出詢問的是 Settings。

屬於 Bar、Launcher 或 Screen Capture 的偏好設定不在這裡編輯。Remy'a 應用程式頁面會列出它們的註冊資料，並開啟各應用程式自己的設定視窗。

= 儲存庫

#raw("Cargo.toml                         Rust workspace\nlib/main.dart, lib/app.dart         startup, composition, theme\nlib/features/<feature>/             one feature's UI, state and data\nlib/src/rust/camera_preview/        camera preview wrapper\nlib/src/rust/camera_bridge/         generated Dart bridge\nassets/                             icons and license notices\nlinux/                              GTK runner and packaging templates\ndocs/                               GUI client notes\ntest/                               controllers, widgets, catalog loader\ntool/                               installer and Rust notice generator", block: true)

= 環境設定

- FVM，Flutter SDK 釘選於 `.fvmrc`。
- 來自 `rustup` 的 Rust，並使用 `rust-toolchain.toml` 中的 rustfmt 與 Clippy。
- 開發時需要同層的 `../remya-core` 檢出，版本為 `.github/workflows/linux.yml` 所釘選的修訂，供 `remya_client`、`remya_ui` 與攝影機 crate 使用。
- Linux 上的 Flutter 建置工具：Clang、CMake、Ninja、pkg-config 與 GTK 3。
- 攝影機預覽動態連結到 PipeWire，以及 1.28 或更新版本的 GStreamer 與其基礎外掛。
- 已安裝的 Core，供 D-Bus 啟用與系統整合使用。GUI 不把它們內嵌進來。

#raw("fvm install\nfvm flutter pub get\nfvm flutter run -d linux", block: true, lang: "fish")

= 檢查

挑選與這次變更相符的檢查。為不明顯的邏輯保留一個針對性的測試，並在桌面上實際操作受影響的頁面。分析通過，以及 widget 測試顯示綠色，並不代表圖示字元已經繪製出來。圖示變更之後，請在重新建置前刪除 `.dart_tool/flutter_build/` 下產生的 `release_bundle_linux-x64_assets.stamp` 檔案，讓打包的圖示字型包含新字元，然後查看已安裝的視窗。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\nfvm flutter build linux --debug", block: true, lang: "fish")

偵錯與發布建置共用暫存的原生引擎檔案，請一次只執行一種。Rust 相依項目變更之後，請更新隨附的聲明：

#raw("python tool/generate_rust_notices.py", block: true, lang: "fish")

發布安裝會寫入套件、`remya_settings` 命令、桌面項目與圖示。它會拒絕取代正在執行的複本。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`python tool/check_source_length.py` 會在 Rust 或 Dart 檔案超過 800 行時提出警告。
