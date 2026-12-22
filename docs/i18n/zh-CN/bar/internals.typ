#import "/components.typ": *

#title[配置与内部机制]

= 技术栈

Bar 基于 Flutter（3.47.9）和 Material Design 3 Expressive 构建，并结合 Rust（2024 edition）与 `gtk-layer-shell`。由单个 Flutter 引擎统一驱动各显示器上的状态栏、悬浮卡片（`BarPopup`）、工具提示以及独立设置窗口。

每个状态栏会在其所属的 GDK 显示器的 `top` 或 `bottom` 边缘保留 40 逻辑像素的独占层区域。

= 文件与服务

安装过程会执行以下操作：

- 将程序包放置在 `$XDG_DATA_HOME/remya/remya_bar/`；
- 将 `remya_bar` 添加到 `~/.local/bin`；
- 在 `$XDG_DATA_HOME/remya/apps/remya-bar.json` 向 Core 注册 Bar 的偏好设置模式（偏好设置通过 Core 以 `AppPreferences('remya-bar')` 进行读写）；
- 在 `graphical-session.target` 下启用用户服务单元 `top.remya.bar.service`。

通知历史存储在 SQLite 数据库中。暂存架状态位于 `$XDG_STATE_HOME/remya/bar/shelf.json`。粘贴的图片保存在旁边的 `shelf-images/` 中，并在它们离开暂存架且撤销无法再恢复之后删除。

= 依赖项

- *必需*：`gtk-layer-shell`（动态链接，LGPL）、`wayland`、`libxkbcommon`、`sqlite`、`inter-font`、`noto-fonts-cjk`、`networkmanager`、`bluez` 以及 Remy'a Core。
- *可选*：`nvidia-utils`（通过 NVML 使用 `libnvidia-ml.so.1` 获取 NVIDIA GPU 指标）和 `codexbar-cli`（`codexbar` 可执行文件，用于 AI 额度圆环）。

其他集成：媒体控制使用 MPRIS；托盘实现了原生的 StatusNotifierItem（SNI）宿主与 DBusMenu 客户端；软件调暗使用 `hyprsunset`；Google 日历、Google Tasks 以及 Google 头像同步通过 Core 的 Google OAuth 集成实现；快捷设置可以从亮度滑块切换 Core 的自动亮度。

= 图层命名空间与命令行

通知面板和侧边栏分别使用 `top.remya.bar/notifications-panel` 和 `top.remya.bar/sidebar` 图层命名空间；请在 Hyprland 中禁用它们的 `layersIn` 动画（参见 #link("/docs/bar/install")[安装与更新]）。

有关命令行参数、设置页面 ID 以及 D-Bus 快捷键信号，请参阅 #link("/docs/bar/cli")[命令行]。从源码构建见 #link("/docs/bar/development")[开发]。
