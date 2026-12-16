#import "/components.typ": *

#title[开发]

Launcher 仓库如何组织、构建需要什么，以及应运行哪些检查。服务与排序见 #link("/docs/launcher/internals")[配置与内部机制]。参数见 #link("/docs/launcher/cli")[命令行]。发布测量见 #link("/docs/launcher/benchmark")[性能测试]。

= 技术栈

- *Flutter* 通过 FVM 固定在 3.50.2。界面为 Material Design 3 Expressive（`material_ui`）。共享控件来自 `remya_ui`，文件与文件夹图标来自 `remya_file_icons`。
- *Rust* 为 2024 edition，Cargo 工作区位于仓库根目录，工具链通道见 `rust-toolchain.toml`。
- `core` crate 是共享的搜索排序模型。它不做 I/O，也没有依赖，因此应用、文件与网页的分数可以直接比较。
- 常驻辅助进程与按需 sidecar 通过本地 Unix 套接字和结构化标准输入输出与 Flutter 通信。`remya-launcher-clipboard` 与 `remya-launcher-apps` 是 systemd 用户服务。计算器、文件与网页在某次搜索需要时才启动。
- *GTK 与 `gtk-layer-shell`* 负责覆盖层、输入法处理，以及无装饰的 `--settings` 窗口。layer-shell 库保持动态链接。
- *Remy'a Core* 通过 `remya_client` 与 `remya_ui` 以 `top.remya.Core1` 访问，用于共享主题、字体以及 Launcher 的偏好设置。

#raw("Flutter UI (overlay, previews, settings)\n        │  Unix sockets and stdio\nRust workspace\n  core         ranking model, no I/O\n  apps         resident application index\n  clipboard    resident Wayland clipboard watcher\n  files, web, calculator    on-demand sidecars\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, preferences", block: true)

= 仓库

- `lib/main.dart` 与 `lib/app.dart` 解析参数并组合根组件。
- `lib/features/` 包含 `launcher`、`apps`、`windows`、`files`、`web`、`clipboard`、`calculator`、`emoji` 与 `preview`。
- `lib/src/rust/` 包含 `core`、`apps`、`clipboard`、`calculator`、`files` 与 `web`。
- `linux/` 是 GTK 运行器与桌面元数据。
- `packaging/aur/` 存放 Arch 打包配方。
- `showcase/` 渲染 README 配图。参见 `showcase/README.md`。
- `benchmark/run.py` 是发布性能测试。`tool/install.py` 安装程序包与用户服务。

= 环境准备

- FVM，Flutter SDK 固定在 `.fvmrc`。
- 来自 `rustup` 的 Rust。
- 开发期间需要同级的 `../remya-core` 检出，以提供 `remya_client`、`remya_ui` 与 `remya_file_icons`。发布程序包不需要它。
- 真实会话需要已安装并正在运行的 Remy'a Core。

#table(
  columns: 2,
  table.header([软件包], [用途]),
  [`gtk3`, `gtk-layer-shell`, `wayland`, `libxkbcommon`, `fontconfig`], [覆盖层、GTK 运行器、输入与字体。],
  [`ripgrep`], [在文件内容中搜索。],
  [`wl-clipboard`], [从一条结果中复制文件或文本。],
  [`clang`, `cmake`, `ninja`, `python`], [原生运行器与 `tool/install.py`。],
  [`inter-font`, `ttf-jetbrains-mono`, `noto-fonts-emoji`, `noto-fonts-cjk`], [显示、等宽、表情与 CJK 的可选默认字体。],
)

#raw("fvm install\nfvm flutter pub get --enforce-lockfile", block: true, lang: "fish")

= 检查

调试与发布 Flutter 构建共用临时的原生引擎文件，因此请一次只运行一种。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\npython -m unittest tool.test_install\n\ncargo fmt --all -- --check\ncargo clippy --locked --workspace --all-targets -- -D warnings\ncargo test --locked --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` 会在某个 Rust 或 Dart 文件超过 800 行时给出警告。已安装后的桌面行为，包括输入法与拖放，对照正在运行的程序包检查，组件测试之外还需要这一步。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

性能测试会在数分钟内打开并关闭真实窗口，并切换快速启动。结束后会恢复该偏好与预热单元。在您正在使用的机器上运行之前，请先阅读 #link("/docs/launcher/benchmark")[性能测试]。
