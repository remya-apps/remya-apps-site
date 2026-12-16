#import "/components.typ": *

#title[开发]

Settings 仓库如何组织，以及应运行哪些检查。窗口在运行时的行为见 #link("/docs/settings/internals")[内部机制]。参数见 #link("/docs/settings/cli")[命令行]。

= 这个进程是什么

Settings 是 #link("/docs/core")[Remy'a Core] 的可随时退出的 Flutter 客户端。关闭窗口即结束进程并释放引擎。它不会停止 `remyad`。导航来自 `Get("catalog")`，页面内容来自 `Get("page:<id>")`，搜索来自 Core 的 `Search`。Settings 不自行保存一份设置目录副本。

进程内唯一的 Rust 是 `lib/src/rust/camera_preview/` 下的摄像头预览封装，通过 `flutter_rust_bridge` 2.13.0 连接。生成的代码位于 `lib/src/rust/camera_bridge/`，只重新生成，不手工修改。其余一切，包括系统写入，都留在 Core。来自 Bar 或其他以读为主的客户端的请求，不应该成为触发授权提示的原因。发出授权询问的是 Settings。

属于 Bar、Launcher 或 Screen Capture 的偏好设置不在这里编辑。Remy'a 应用页面列出它们的注册信息，并打开每个应用自己的设置窗口。

= 仓库

#raw("Cargo.toml                         Rust workspace\nlib/main.dart, lib/app.dart         startup, composition, theme\nlib/features/<feature>/             one feature's UI, state and data\nlib/src/rust/camera_preview/        camera preview wrapper\nlib/src/rust/camera_bridge/         generated Dart bridge\nassets/                             icons and license notices\nlinux/                              GTK runner and packaging templates\ndocs/                               GUI client notes\ntest/                               controllers, widgets, catalog loader\ntool/                               installer and Rust notice generator", block: true)

= 环境准备

- FVM，Flutter SDK 固定在 `.fvmrc`。
- 来自 `rustup` 的 Rust，rustfmt 与 Clippy 由 `rust-toolchain.toml` 提供。
- 同级的 `../remya-core` 检出，修订与 `.github/workflows/linux.yml` 所固定的一致，用于 `remya_client`、`remya_ui` 以及摄像头 crate。
- Linux 上的 Flutter 构建工具：Clang、CMake、Ninja、pkg-config 与 GTK 3。
- 摄像头预览动态链接到 PipeWire，以及 1.28 或更高版本的 GStreamer（含基础插件）。
- 已安装的 Core，用于 D-Bus 激活与各项系统集成。图形界面不把这些集成随包附带。

#raw("fvm install\nfvm flutter pub get\nfvm flutter run -d linux", block: true, lang: "fish")

= 检查

选择与这次变更相符的检查。为并不一目了然的逻辑保留一项针对性测试，并在桌面上实际操作受影响的页面。静态分析与通过的组件测试并不能表明某个图标字形已经渲染出来。图标变更之后，重新构建前先删除 `.dart_tool/flutter_build/` 下生成的 `release_bundle_linux-x64_assets.stamp` 文件，使打包的图标字体包含新字形，然后查看已安装的窗口。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\nfvm flutter build linux --debug", block: true, lang: "fish")

调试与发布构建共用临时的原生引擎文件，因此请一次只运行一种。Rust 依赖变更之后，刷新随包的许可声明：

#raw("python tool/generate_rust_notices.py", block: true, lang: "fish")

发布安装会写入程序包、`remya_settings` 命令、桌面项与图标。它拒绝替换正在运行的副本。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`python tool/check_source_length.py` 会在某个 Rust 或 Dart 文件超过 800 行时给出警告。
