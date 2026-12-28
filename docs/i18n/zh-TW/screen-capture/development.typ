#import "/components.typ": *

#title[開發]

Screen Capture 儲存庫如何組成、建置需要什麼，以及要執行哪些檢查。偏好設定與擷取管線在 #link("/docs/screen-capture/internals")[設定與內部架構]。子指令在 #link("/docs/screen-capture/cli")[命令列]。發布測量是 #link("/docs/screen-capture/benchmark")[效能測試]。

= 技術堆疊

- *Flutter* 透過 FVM 釘選在 3.50.2，UI 為 Material Design 3 Expressive（`material_ui`）。
- *Rust* 為 2024 版，位於儲存庫根目錄的 Cargo 工作區，通道見 `rust-toolchain.toml`。
- *`flutter_rust_bridge` 2.13.0* 公開 `capture` 與 `ocr` crate。`capture` 負責 Wayland 畫面擷取、PNG 編碼、QR 解碼與捲動拼接。`ocr` 執行離線的 PP-OCRv6。產生的橋接程式碼不手動編輯。
- *GTK 與 `gtk-layer-shell`* 負責每台顯示器的覆蓋層、浮動工具列，以及無裝飾的編輯器與設定視窗。
- 錄影使用 GPU Screen Recorder。影片編輯器透過 `media_kit` 使用 `libmpv` 做預覽，並使用 FFmpeg 產生縮圖與匯出。
- *Remy'a Core* 透過 `remya_client` 與 `remya_ui` 以 `top.remya.Core1` 存取，用於共用主題、字型、介面語言與 Screen Capture 的偏好設定。

#raw("Flutter UI (overlays, editors, ruler, settings)\n        │  flutter_rust_bridge 2.13.0\nRust workspace\n  capture    Wayland frames, PNG, QR, scrolling stitches\n  ocr        offline PP-OCRv6\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, language, preferences", block: true)

= 儲存庫

- `lib/main.dart` 與 `lib/app.dart` 分派子指令、啟動常駐處理程序，並套用主題。
- `lib/features/` 包含 `screenshot`、`image_editor`、`text_recognition`、`recording`、`video_editor`、`color_picker`、`ruler`、`settings` 與 `capture_controls`。
- `lib/src/rust/` 包含 `capture`、`ocr` 與 `core`。`lib/src/rust_bridge/` 是產生的 Dart 端。
- `linux/` 是原生執行器與桌面封裝，包含 `remya-screen-capture.json`。
- `showcase/` 繪製 README 圖。見 `showcase/README.md`。
- `benchmark/run.py` 是發布效能測試。`tool/install.py` 安裝套件。

= 環境設定

- FVM，Flutter SDK 釘選於 `.fvmrc`。
- 來自 `rustup` 的 Rust。
- 開發時需要同層、版本為 Core `v0.7.0` 的 `../remya-core` 檢出，供 `remya_client` 與 `remya_ui` 使用。發布套件不需要它。
- 真實工作階段需要已安裝並正在執行的 Remy'a Core。

#table(
  columns: 2,
  table.header([套件], [用途]),
  [`grim`, `wl-clipboard`], [Wayland 擷取的後備方案，以及剪貼簿。],
  [`gtk-layer-shell`, `wayland`, `wayland-protocols`], [覆蓋層與原生執行器。],
  [`fontconfig`], [編輯器的字型清單。],
  [`gpu-screen-recorder`], [硬體螢幕錄影。],
  [`ffmpeg`, `mpv`, `libepoxy`], [預覽、時間軸縮圖與匯出。],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

橋接 API 變更之後，以 codegen 2.13.0 重新產生，再格式化兩端：

#raw("flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\ncargo fmt --all\nfvm dart format lib/src/rust_bridge", block: true, lang: "fish")

= 檢查

偵錯與發布的 Flutter 建置共用暫存的原生引擎檔案，請一次只執行一種。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` 會在 Rust 或 Dart 檔案超過 800 行時提出警告。測試套件通過，並不代表覆蓋層出現在正確的顯示器上。請在真實的 Hyprland 工作階段上檢查您改過的快捷鍵。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

效能測試會在每一台顯示器上反覆開啟區域覆蓋層，並切換快速啟動。結束後會還原偏好設定與預熱單元。在您正在使用的機器上執行之前，請先看 #link("/docs/screen-capture/benchmark")[效能測試]。
