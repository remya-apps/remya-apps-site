#import "/components.typ": *

#title[开发]

Screen Capture 仓库如何组织、构建需要什么，以及应运行哪些检查。偏好设置与捕获管线见 #link("/docs/screen-capture/internals")[配置与内部机制]。子命令见 #link("/docs/screen-capture/cli")[命令行]。发布测量见 #link("/docs/screen-capture/benchmark")[性能测试]。

= 技术栈

- *Flutter* 通过 FVM 固定在 3.50.2，界面为 Material Design 3 Expressive（`material_ui`）。
- *Rust* 为 2024 edition，Cargo 工作区位于仓库根目录，工具链通道见 `rust-toolchain.toml`。
- *`flutter_rust_bridge` 2.13.0* 导出 `capture` 与 `ocr` 这两个 crate。`capture` 负责 Wayland 帧捕获、PNG 编码、二维码解码与滚动拼接。`ocr` 运行离线的 PP-OCRv6。生成的桥接代码不手工修改。
- *GTK 与 `gtk-layer-shell`* 负责每台显示器上的遮罩层、悬浮工具栏，以及无装饰的编辑器与设置窗口。
- 录屏使用 GPU Screen Recorder。视频编辑器通过 `media_kit` 使用 `libmpv` 做预览，并用 FFmpeg 生成缩略图与导出。
- *Remy'a Core* 通过 `remya_client` 与 `remya_ui` 以 `top.remya.Core1` 访问，用于共享主题、字体、界面语言以及 Screen Capture 的偏好设置。

#raw("Flutter UI (overlays, editors, ruler, settings)\n        │  flutter_rust_bridge 2.13.0\nRust workspace\n  capture    Wayland frames, PNG, QR, scrolling stitches\n  ocr        offline PP-OCRv6\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, language, preferences", block: true)

= 仓库

- `lib/main.dart` 与 `lib/app.dart` 分发子命令、启动常驻进程并应用主题。
- `lib/features/` 包含 `screenshot`、`image_editor`、`text_recognition`、`recording`、`video_editor`、`color_picker`、`ruler`、`settings` 与 `capture_controls`。
- `lib/src/rust/` 包含 `capture`、`ocr` 与 `core`。`lib/src/rust_bridge/` 是生成的 Dart 一侧。
- `linux/` 是原生运行器与桌面打包，其中包括 `remya-screen-capture.json`。
- `showcase/` 渲染 README 配图。参见 `showcase/README.md`。
- `benchmark/run.py` 是发布性能测试。`tool/install.py` 安装程序包。

= 环境准备

- FVM，Flutter SDK 固定在 `.fvmrc`。
- 来自 `rustup` 的 Rust。
- 开发期间需要固定在 Core `v0.7.0` 的同级 `../remya-core` 检出，以提供 `remya_client` 与 `remya_ui`。发布程序包不需要它。
- 真实会话需要已安装并正在运行的 Remy'a Core。

#table(
  columns: 2,
  table.header([软件包], [用途]),
  [`grim`, `wl-clipboard`], [Wayland 捕获的回退方案，以及剪贴板。],
  [`gtk-layer-shell`, `wayland`, `wayland-protocols`], [遮罩层与原生运行器。],
  [`fontconfig`], [编辑器的字体列表。],
  [`gpu-screen-recorder`], [硬件屏幕录制。],
  [`ffmpeg`, `mpv`, `libepoxy`], [预览、时间线缩略图与导出。],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

桥接 API 变更后，用 codegen 2.13.0 重新生成，然后格式化两侧：

#raw("flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\ncargo fmt --all\nfvm dart format lib/src/rust_bridge", block: true, lang: "fish")

= 检查

调试与发布 Flutter 构建共用临时的原生引擎文件，因此请一次只运行一种。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` 会在某个 Rust 或 Dart 文件超过 800 行时给出警告。测试全部通过并不说明遮罩层落在了正确的显示器上。请在真实的 Hyprland 会话中检查您改过的快捷键。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

性能测试会在每一台显示器上反复打开区域遮罩层，并切换快速启动。结束后会恢复该偏好与预热单元。在您正在使用的机器上运行之前，请先阅读 #link("/docs/screen-capture/benchmark")[性能测试]。
