#import "/components.typ": *

#title[开发]

如何构建 Core，以及应运行哪些检查。项目的各个部分见 #link("/docs/core/architecture")[架构]。两项测量见 #link("/docs/core/benchmark")[性能测试]。

= 您在构建什么

Core 是一个不含 Flutter 的守护进程，外加一条编译好的 Dart 命令。`cargo build --release` 会生成 `remyad` 与 `remya-core-update`。`fvm dart compile exe tool/remya_cli.dart` 会生成 `remya`。发布归档包含这三个二进制文件、D-Bus 激活模板、更新器的 polkit 规则、许可证以及文档输入。其中没有图形界面。

各应用依赖 `packages/` 中的 Dart 软件包：`remya_client`（不含 Flutter）、`remya_ui`（主题与设置控件）以及 `remya_file_icons`（文件与文件夹图标）。开发期间这些软件包是路径依赖。已发布的应用会固定到某个 Core 标签。

不要把某一个应用的偏好逻辑放进守护进程。应用把自己的键加到 `remya/apps/<id>.json` 下的注册文件中。

= 环境准备

- 来自 `rustup` 的 Rust，通道见 `rust-toolchain.toml`。
- FVM，Dart SDK 固定在 `.fvmrc`，用于 `remya` 与各个软件包。
- 普通用户会话。守护进程不以 root 运行。特权工作经由单独的更新器进行，并且只在 Settings 完成过一次授权之后。

以 `--debug-root <repo>` 启动的调试运行读取 `<repo>/config/…`。普通运行使用 `$XDG_CONFIG_HOME/remya/`。

= NixOS

开发 shell、一次私有的 D-Bus 冒烟测试，以及在 Hyprland 虚拟机里让 Core 与各应用一起运行，写在 #link("https://github.com/remya-apps/remya-core/blob/v0.6.0/docs/nixos-debug.md")[NixOS 调试] 中。可以用 `python tests/auto_brightness_smoke.py` 检查自动亮度，该脚本在隔离的总线上使用模拟传感器。

= 检查

#raw("(cd packages/remya_client && fvm dart analyze)\n(cd packages/remya_ui && fvm flutter analyze)\n(cd packages/remya_file_icons && fvm flutter analyze && fvm flutter test)\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace", block: true, lang: "fish")

`python tool/check_source_length.py` 会在某个 Rust 或 Dart 文件超过 800 行时给出警告。系统写入测试使用隔离的 XDG 根目录和隔离的 GSettings 状态。这些测试不得修改本机的 Hyprland 配置。

三个二进制文件、激活文件与用户单元的源码安装，是在一次发布构建上运行 `python tool/install.py`。可选的 Arch 更新器是单独且需要显式执行的一步：`sudo python tool/install_system_updater.py`。安装或升级 Core 不会安装任何图形界面。
