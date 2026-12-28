#import "/components.typ": *

#title[开发]

Bar 仓库如何组织、构建需要什么，以及应运行哪些检查。运行时文件与命令行见 #link("/docs/bar/internals")[配置与内部机制] 和 #link("/docs/bar/cli")[命令行]。发布测量见 #link("/docs/bar/benchmark")[性能测试]。

= 技术栈

- *Flutter* 通过 FVM 固定在 3.47.9，界面为 Material Design 3 Expressive（`material_ui`）。Flutter 3.50.2 在使用 Mesa EGL 呈现 Wayland 帧时可能崩溃。在 #link("https://github.com/remya-apps/remya-bar/blob/v0.7.0/test/bar_window_smoke.py")[`test/bar_window_smoke.py`] 于真实 Hyprland 会话中跑过之前，不要上调这一固定版本。
- *Rust* 为 2024 edition，Cargo 工作区位于仓库根目录，工具链通道见 `rust-toolchain.toml`。
- *`flutter_rust_bridge` 2.13.0* 将两个手写 crate 连接到 Flutter：`remya_bar_hyprland`（Hyprland IPC）与 `remya_bar_system`（缓存的 `/proc`、sysfs、GPU 与 MPRIS）。生成的桥接代码不手工修改。
- *GTK 与 `gtk-layer-shell`* 负责每台显示器上的状态栏窗口、悬浮的 `BarPopup` 宿主，以及独立的 `--settings` 窗口。layer-shell 库为 LGPL，并保持动态链接。
- *Remy'a Core* 通过 `remya_client` 与 `remya_ui`，以会话总线上的 `top.remya.Core1` 访问。Core 存储共享主题与 Bar 的偏好设置。同一个 Flutter 引擎绘制每一台显示器、各个弹出层以及设置窗口。

#raw("Flutter UI (bars, popups, settings)\n        │  flutter_rust_bridge\nRust workspace\n  hyprland   Hyprland socket IPC and events\n  system     /proc, sysfs, GPU, MPRIS, tray\n        │  D-Bus top.remya.Core1\nremyad     theme, preferences, Google account", block: true)

= 仓库

- `lib/main.dart` 与 `lib/app.dart` 启动进程并组合根组件。
- `lib/features/<feature>/` 将每个功能的界面、状态与数据访问放在一起。功能包括工作区、暂存架、天气、时间、通知、托盘、资源与侧边栏。
- `lib/src/rust/` 存放各个 crate：`hyprland`、`system`、空的 `core` crate，以及生成的桥接 crate。
- `linux/` 是原生 GTK 运行器、layer-shell 设置与打包。
- `linux/packaging/remya-bar.json` 是 Core 所安装的偏好设置模式。
- `showcase/` 用真实组件渲染 README 配图。参见 `showcase/README.md`。
- `benchmark/run.py` 是发布性能测试。`tool/install.py` 安装程序包与 systemd 用户单元。
- `assets/icons/` 存放应用图标与功能图标。

= 环境准备

- FVM，Flutter SDK 固定在 `.fvmrc`。
- 来自 `rustup` 的 Rust，以便工作区工具链文件生效。
- 开发期间需要同级的 `../remya-core` 检出。它提供 `packages/remya_client`、`packages/remya_ui` 与 `packages/remya_file_icons`。已编译的发布程序包不需要该检出。
- 真实会话需要已安装并正在运行的 Remy'a Core（`top.remya.Core1` 激活与 `top.remya.core.service`）。

用于构建和运行的 Arch 软件包：

#table(
  columns: 2,
  table.header([软件包], [用途]),
  [`gtk-layer-shell`, `wayland`, `libxkbcommon`, `wayland-protocols`], [Layer-shell 表面、输入，以及 `wayland-scanner`。],
  [`sqlite`], [通知历史。],
  [`wl-clipboard`], [可选。暂存架上的复制与粘贴，包括剪贴板图片。],
  [`inter-font`, `noto-fonts-cjk`], [界面字体与 CJK 回退。构建时 CJK 是可选的。],
  [`networkmanager`, `bluez`], [快捷设置中的网络与蓝牙开关。],
  [`nvidia-utils`], [可选。用于 NVIDIA GPU 指标的 `libnvidia-ml.so.1`。],
  [`codexbar-cli`], [可选。用于 AI 额度的 `codexbar` 可执行文件。],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

桥接 API 变更后，用 `flutter_rust_bridge_codegen` 2.13.0 重新生成两处桥接，并让 `cargo-expand` 位于 `PATH` 中。使用 FVM 的 Flutter SDK：

#raw("PATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\nPATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.system.yaml\nfvm dart format lib/src/rust/hyprland_bridge lib/src/rust/system_bridge\ncargo fmt --all", block: true, lang: "fish")

= 检查

按变更运行对应的检查。调试与发布 Flutter 构建共用临时的原生引擎文件，因此不要同时运行。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug\ncmake --build build/linux/x64/debug --target bar_lifecycle_test\nbuild/linux/x64/debug/bundle/bar_lifecycle_test\npython test/bar_window_smoke.py", block: true, lang: "fish")

`bar_lifecycle_test` 覆盖原生窗口的生命周期。`bar_window_smoke.py` 需要正在运行的 Hyprland 会话，并检查图层表面。`python tool/check_source_length.py` 会在某个 Rust 或 Dart 文件超过 800 行时给出警告。

发布安装为：

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`tool/install.py` 安装到您的 XDG 数据主目录下，为图形会话启用 `top.remya.bar.service`，并重启该服务。若该单元就是您日常使用的状态栏，只停止您额外启动的开发进程。
