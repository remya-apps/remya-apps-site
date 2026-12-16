#import "/components.typ": *

#title[開發]

Launcher 儲存庫如何組成、建置需要什麼，以及要執行哪些檢查。服務與排序在 #link("/docs/launcher/internals")[設定與內部架構]。旗標在 #link("/docs/launcher/cli")[命令列]。發布測量是 #link("/docs/launcher/benchmark")[效能測試]。

= 技術堆疊

- *Flutter* 透過 FVM 釘選在 3.50.2。UI 為 Material Design 3 Expressive（`material_ui`）。共用控制項來自 `remya_ui`，檔案與資料夾圖示來自 `remya_file_icons`。
- *Rust* 為 2024 版，位於儲存庫根目錄的 Cargo 工作區，通道見 `rust-toolchain.toml`。
- `core` crate 是共用的搜尋排序模型。它不做 I/O，也沒有相依項目，因此應用程式、檔案與網頁的分數可以直接比較。
- 常駐輔助程式與隨需 sidecar 透過本機 Unix socket 與結構化的標準輸入輸出和 Flutter 通訊。`remya-launcher-clipboard` 與 `remya-launcher-apps` 是 systemd 使用者服務。計算機、檔案與網頁會在搜尋需要時才啟動。
- *GTK 與 `gtk-layer-shell`* 負責覆蓋層、輸入法處理，以及無裝飾的 `--settings` 視窗。layer-shell 函式庫保持動態連結。
- *Remy'a Core* 透過 `remya_client` 與 `remya_ui` 以 `top.remya.Core1` 存取，用於共用主題、字型與 Launcher 的偏好設定。

#raw("Flutter UI (overlay, previews, settings)\n        │  Unix sockets and stdio\nRust workspace\n  core         ranking model, no I/O\n  apps         resident application index\n  clipboard    resident Wayland clipboard watcher\n  files, web, calculator    on-demand sidecars\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, preferences", block: true)

= 儲存庫

- `lib/main.dart` 與 `lib/app.dart` 解析旗標並組合根 widget。
- `lib/features/` 包含 `launcher`、`apps`、`windows`、`files`、`web`、`clipboard`、`calculator`、`emoji` 與 `preview`。
- `lib/src/rust/` 包含 `core`、`apps`、`clipboard`、`calculator`、`files` 與 `web`。
- `linux/` 是 GTK 執行器與桌面中繼資料。
- `packaging/aur/` 存放 Arch 配方。
- `showcase/` 繪製 README 圖。見 `showcase/README.md`。
- `benchmark/run.py` 是發布效能測試。`tool/install.py` 安裝套件與使用者服務。

= 環境設定

- FVM，Flutter SDK 釘選於 `.fvmrc`。
- 來自 `rustup` 的 Rust。
- 開發時需要同層的 `../remya-core` 檢出，供 `remya_client`、`remya_ui` 與 `remya_file_icons` 使用。發布套件不需要它。
- 真實工作階段需要已安裝並正在執行的 Remy'a Core。

#table(
  columns: 2,
  table.header([套件], [用途]),
  [`gtk3`, `gtk-layer-shell`, `wayland`, `libxkbcommon`, `fontconfig`], [覆蓋層、GTK 執行器、輸入與字型。],
  [`ripgrep`], [搜尋檔案內容。],
  [`wl-clipboard`], [從結果複製檔案或文字。],
  [`clang`, `cmake`, `ninja`, `python`], [原生執行器與 `tool/install.py`。],
  [`inter-font`, `ttf-jetbrains-mono`, `noto-fonts-emoji`, `noto-fonts-cjk`], [顯示、等寬、Emoji 與 CJK 的選用預設字型。],
)

#raw("fvm install\nfvm flutter pub get --enforce-lockfile", block: true, lang: "fish")

= 檢查

偵錯與發布的 Flutter 建置共用暫存的原生引擎檔案，請一次只執行一種。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\npython -m unittest tool.test_install\n\ncargo fmt --all -- --check\ncargo clippy --locked --workspace --all-targets -- -D warnings\ncargo test --locked --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` 會在 Rust 或 Dart 檔案超過 800 行時提出警告。已安裝的桌面行為（包含輸入法與拖放）是對照正在執行的套件檢查，而不是只靠 widget 測試。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

效能測試會開啟並關閉真實視窗數分鐘，並切換快速啟動。結束後會還原偏好設定與預熱單元。在您正在使用的機器上執行之前，請先看 #link("/docs/launcher/benchmark")[效能測試]。
