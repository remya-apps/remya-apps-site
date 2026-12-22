#import "/components.typ": *

#title[開發]

Bar 儲存庫如何組成、建置需要什麼，以及要執行哪些檢查。執行期檔案與命令列在 #link("/docs/bar/internals")[設定與內部架構] 與 #link("/docs/bar/cli")[命令列]。發布測量是 #link("/docs/bar/benchmark")[效能測試]。

= 技術堆疊

- *Flutter* 透過 FVM 釘選在 3.47.9，UI 為 Material Design 3 Expressive（`material_ui`）。Flutter 3.50.2 以 Mesa EGL 呈現 Wayland 畫面時可能當機。在真實 Hyprland 工作階段上執行過 #link("https://github.com/remya-apps/remya-bar/blob/v0.6.0/test/bar_window_smoke.py")[`test/bar_window_smoke.py`] 之前，不要調高這個釘選版本。
- *Rust* 為 2024 版，位於儲存庫根目錄的 Cargo 工作區，通道見 `rust-toolchain.toml`。
- *`flutter_rust_bridge` 2.13.0* 把兩個手寫 crate 接到 Flutter：`remya_bar_hyprland`（Hyprland IPC）與 `remya_bar_system`（快取的 `/proc`、sysfs、GPU 與 MPRIS）。產生的橋接程式碼不手動編輯。
- *GTK 與 `gtk-layer-shell`* 負責每台顯示器的狀態列視窗、浮動的 `BarPopup` 宿主，以及獨立的 `--settings` 視窗。layer-shell 函式庫為 LGPL，並保持動態連結。
- *Remy'a Core* 透過工作階段匯流排上的 `top.remya.Core1`，經由 `remya_client` 與 `remya_ui` 存取。Core 儲存共用主題與 Bar 的偏好設定。同一個 Flutter 引擎繪製每一台顯示器、各個彈出視窗與設定視窗。

#raw("Flutter UI (bars, popups, settings)\n        │  flutter_rust_bridge\nRust workspace\n  hyprland   Hyprland socket IPC and events\n  system     /proc, sysfs, GPU, MPRIS, tray\n        │  D-Bus top.remya.Core1\nremyad     theme, preferences, Google account", block: true)

= 儲存庫

- `lib/main.dart` 與 `lib/app.dart` 啟動處理程序並組合根 widget。
- `lib/features/<feature>/` 把每個功能的 UI、狀態與資料存取放在一起。功能包含工作區、置物架、天氣、時間、通知、系統匣、資源與側邊欄。
- `lib/src/rust/` 存放 crate：`hyprland`、`system`、一個空的 `core` crate，以及產生的橋接 crate。
- `linux/` 是原生 GTK 執行器、layer-shell 設定與封裝。
- `linux/packaging/remya-bar.json` 是 Core 所安裝的偏好設定結構描述。
- `showcase/` 以真實 widget 繪製 README 圖。見 `showcase/README.md`。
- `benchmark/run.py` 是發布效能測試。`tool/install.py` 安裝套件與 systemd 使用者單元。
- `assets/icons/` 存放應用程式圖示與功能圖示。

= 環境設定

- FVM，Flutter SDK 釘選於 `.fvmrc`。
- 來自 `rustup` 的 Rust，這樣工作區的工具鏈檔才會生效。
- 開發時需要同層的 `../remya-core` 檢出。它提供 `packages/remya_client`、`packages/remya_ui` 與 `packages/remya_file_icons`。編譯完成的發布套件不需要那份檢出。
- 真實工作階段需要已安裝並正在執行的 Remy'a Core（`top.remya.Core1` 啟用與 `top.remya.core.service`）。

建置與執行所用的 Arch 套件：

#table(
  columns: 2,
  table.header([套件], [用途]),
  [`gtk-layer-shell`, `wayland`, `libxkbcommon`, `wayland-protocols`], [Layer-shell 表面、輸入，以及 `wayland-scanner`。],
  [`sqlite`], [通知歷史記錄。],
  [`wl-clipboard`], [選用。置物架上的複製與貼上，包含剪貼簿圖片。],
  [`inter-font`, `noto-fonts-cjk`], [UI 字型與 CJK 後備字型。建置時 CJK 為選用。],
  [`networkmanager`, `bluez`], [快速設定的網路與藍牙切換。],
  [`nvidia-utils`], [選用。NVIDIA GPU 指標所用的 `libnvidia-ml.so.1`。],
  [`codexbar-cli`], [選用。AI 配額所用的 `codexbar` 執行檔。],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

橋接 API 變更之後，以 `flutter_rust_bridge_codegen` 2.13.0 與 `PATH` 上的 `cargo-expand` 重新產生兩條橋接。請使用 FVM 的 Flutter SDK：

#raw("PATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\nPATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.system.yaml\nfvm dart format lib/src/rust/hyprland_bridge lib/src/rust/system_bridge\ncargo fmt --all", block: true, lang: "fish")

= 檢查

執行與這次變更相符的檢查。偵錯與發布的 Flutter 建置共用暫存的原生引擎檔案，因此不要同時執行。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug\ncmake --build build/linux/x64/debug --target bar_lifecycle_test\nbuild/linux/x64/debug/bundle/bar_lifecycle_test\npython test/bar_window_smoke.py", block: true, lang: "fish")

`bar_lifecycle_test` 涵蓋原生視窗的生命週期。`bar_window_smoke.py` 需要正在執行的 Hyprland 工作階段，並檢查圖層表面。`python tool/check_source_length.py` 會在 Rust 或 Dart 檔案超過 800 行時提出警告。

發布安裝如下：

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`tool/install.py` 會安裝到您的 XDG 資料主目錄，為圖形工作階段啟用 `top.remya.bar.service`，並重新啟動它。若這個單元就是您日常使用的狀態列，請只停止您額外啟動的開發處理程序。
