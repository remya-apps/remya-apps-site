#import "/components.typ": *

#title[架构]

Core 是 Hyprland 上每款 Remy'a 应用的共享后端（Rust 2024、D-Bus、Dart CLI）。所有应用都直接通过会话总线上的版本化 D-Bus API `top.remya.Core1`（对象路径 `/top/remya/Core1`）通信，而不是相互依赖其他图形应用。这使 Bar、Screen Capture、Launcher 与 Settings 保持完全解耦。

#warning[
  Core 目前处于 Beta 阶段。版本之间接口和配置键仍可能发生变化。
]

= 组成组件

- *`remyad`*：常驻 Rust 守护进程（不含 Flutter）。由 `graphical-session.target` 下的 `top.remya.core.service` 启动，或通过 D-Bus 按需激活（`top.remya.Core1.service`）。
- *`remya`*：由 Dart 编译的命令行工具，功能与 `top.remya.Core1` 完全对等。请参阅 #link("/docs/core/cli")[CLI 参考]。
- *`remya-core-update`*：专用的 root 权限更新器（`upgrade [--include-held]`）。它仅通过 `pkexec` 运行固定的 `pacman -Syu` 命令，不开放任意命令执行或单独安装软件包。
- *客户端软件包*：`packages/remya_client` 为纯 Dart D-Bus 客户端；`packages/remya_ui` 提供共享的 Material 主题控制器、身份标识资源、账号与头像控件、文件与图片预览，以及共享的设置控件；`packages/remya_file_icons` 提供共享的 Material 文件与文件夹图标。
- *自动亮度*：`remyad` 可以根据光线传感器、日光估计，或您选择的摄像头调节硬件亮度。它默认关闭。

Core 还负责持久化共享的 Material 主题。有关设置的存储方式请参阅 #link("/docs/core/settings-model")[设置模型]，有关具体路径请参阅 #link("/docs/core/dbus-and-files")[D-Bus 与文件]。
