#import "/components.typ": *

#title[发布说明]

整个套件的发布历史，按时间由新到旧排列。每款应用也都有各自的更新日志：#link("/docs/core/changelog")[Core]、#link("/docs/bar/changelog")[Bar]、#link("/docs/screen-capture/changelog")[Screen Capture]、#link("/docs/launcher/changelog")[Launcher]、#link("/docs/settings/changelog")[Settings]。

= 2026-12-28

== Remy'a Screen Capture v0.8.0 #badge("beta", "Beta")

- 界面跟随共享的 Remy'a 语言。截图、录屏与取色器的行为与 v0.7.1 相同。
- 需要 Core `v0.7.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

== Remy'a Launcher v0.5.0 #badge("beta", "Beta")

- 可以自定义打开 Launcher、剪贴板历史和字符的桌面快捷键，以及 Launcher 内部使用的快捷键。
- 界面跟随共享的 Remy'a 语言。
- 需要 Core `v0.7.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[发布说明]，#link("/docs/launcher")[Launcher 文档]

== Remy'a Bar v0.7.0 #badge("beta", "Beta")

- 按住胶囊即可同时编辑状态栏与快捷设置。拖动胶囊与分组、选择居中的分组，并撤销或重做这些编辑。
- 界面跟随共享的 Remy'a 语言。到期日晚于即将到来范围的任务留在稍后分组中。
- 需要 Core `v0.7.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[发布说明]，#link("/docs/bar")[Bar 文档]

== Remy'a Core v0.7.0 #badge("beta", "Beta")

- Remy'a 应用共享一种界面语言。在您另行选择之前，它们跟随系统语言。
- 快捷键可以在松开按键时运行，包括单独的左或右 Super 键。
- 摄像头自动亮度可以每 1 到 120 分钟测量一次。被遮挡的摄像头会暂停这些读数，暗室会立刻变暗。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[发布说明]，#link("/docs/core")[Core 文档]

= 2026-12-26

== Remy'a Screen Capture v0.7.1 #badge("beta", "Beta")

- 多显示器上的捕获遮罩层打开得更快。
- 快速启动会忽略空闲时的显示器布局变化，因此下一次捕获仍能开始。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

= 2026-12-22

== Remy'a Screen Capture v0.7.0 #badge("beta", "Beta")

- 滚动截图可以手动滚动。自动滚动会让指针不进入画面，并在您使用指针时暂停。
- 区域遮罩层打开更快，快速启动在空闲时占用更少内存。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

== Remy'a Launcher v0.4.0 #badge("beta", "Beta")

- 分组与自然语言日期、汇率在缺失或过期时刷新、切换作用域时保留搜索查询，以及按日常名称与 LaTeX 名称查找符号。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[发布说明]，#link("/docs/launcher")[Launcher 文档]

== Remy'a Bar v0.6.0 #badge("beta", "Beta")

- 将剪贴板图片粘贴到暂存架、编辑已暂存的文本，并打开文件所在位置。快捷设置中的亮度滑块可以打开或关闭自动亮度。
- 随天气变化的配色跟随天气图标。多云与雾保持应用主题。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[发布说明]，#link("/docs/bar")[Bar 文档]

== Remy'a Core v0.6.0 #badge("beta", "Beta")

- 自动亮度可以在每台受支持的显示器上跟随光线。在您开启之前，它保持关闭。
- 主题与外观更新更不容易一直处于阻塞状态。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[发布说明]，#link("/docs/core")[Core 文档]

= 2026-12-16

== Remy'a Screen Capture v0.6.0 #badge("beta", "Beta")

- 使用屏幕标尺测量距离与面积。录制前可选择麦克风，按命名模式为截图文件命名，并使用聚光灯与圆角矩形进行标注。
- 无效的设置会在捕获开始前报告。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

== Remy'a Launcher v0.3.0 #badge("beta", "Beta")

- 日期运算、可固定的计算类型，以及保持固定的计算器历史。文件结果使用共享图标，并为 SVG 与位图提供预览。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[发布说明]，#link("/docs/launcher")[Launcher 文档]

== Remy'a Bar v0.5.0 #badge("beta", "Beta")

- 从工作区胶囊预览窗口，并将窗口拖到另一个工作区。暂存架显示文件预览，逐小时预报将降水量与温度绘在同一张图上。
- 当已安装 Screen Capture 0.6.0 时，快捷设置中的一个磁贴会打开屏幕标尺。如果 Bar 设置中已有 `[actions]` 表，请添加 `ruler = ""`。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[发布说明]，#link("/docs/bar")[Bar 文档]

== Remy'a Core v0.5.0 #badge("beta", "Beta")

- 已托管的快照会跟随已验证的系统变更，而不会把该变更写回桌面。待确认项与失败的写入保持原样。
- 共享的代码主题、Material 文件图标与图片预览。变更后的应用注册会在下一次请求时生效。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[发布说明]，#link("/docs/core")[Core 文档]

= 2026-12-14

== Remy'a Settings v0.1.0-dev.20261214.0 #badge("dev", "Dev")

- 浅色与深色的共享代码主题，以及当已保存设置与系统不一致时更简洁的提示。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[发布说明]，#link("/docs/settings")[Settings 文档]

= 2026-12-05

== Remy'a Bar v0.4.1 #badge("beta", "Beta")

- 修复了快捷设置中的录屏与取色器入口，以配合 Screen Capture v0.5.0。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[发布说明]，#link("/docs/bar")[Bar 文档]

== Remy'a Screen Capture v0.5.0 #badge("beta", "Beta")

- 文字与二维码捕获模式、指针所在屏幕的直接截图，以及标注编辑器内的颜色采样。
- *破坏性变更：* `--record` 与 `--color-picker` 现为子命令 `record` 与 `color`。请更新脚本和 Hyprland 快捷键绑定。`--settings` 与 `--background` 保持不变。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

== Remy'a Launcher v0.2.0 #badge("beta", "Beta")

- 应用、文件、书签与浏览器历史共用同一套排序。右键点击结果即可打开其操作。符号使用与表情相同的搜索。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[发布说明]，#link("/docs/launcher")[Launcher 文档]

== Remy'a Bar v0.4.0 #badge("beta", "Beta")

- 计时器、闹钟与秒表，以及用于文件、文本和新下载内容的暂存架。
- 面向正在运行的状态栏的命令（`timer`、`stopwatch`、`shelf`）、共享的时间与日期格式，以及不再限制固定的 AI 服务商数量。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[发布说明]，#link("/docs/bar")[Bar 文档]

== Remy'a Settings v0.1.0-dev.20261204.0 #badge("dev", "Dev")

- 通行密钥与信息亭页面、共享的字体与时间偏好，以及搜索和页面之间的键盘导航。
- 声音设备的配置文件与端口、AppImage 版本规则，以及更清晰的显示器分区。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[发布说明]，#link("/docs/settings")[Settings 文档]

== Remy'a Core v0.4.0 #badge("beta", "Beta")

- 共享字体与时间格式、带排序的设置搜索、USB 安全密钥通行密钥，以及只运行一个应用的信息亭会话。
- 后台服务在重新加载后占用更少内存。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[发布说明]，#link("/docs/core")[Core 文档]

= 2026-11-28

== Remy'a Screen Capture v0.4.2 #badge("beta", "Beta")

- 显示器布局变化，或关闭一个选区，会释放捕获锁，以便下一次截图可以开始。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

= 2026-11-27

== Remy'a Launcher v0.1.1 #badge("beta", "Beta")

- 在常驻模式下，重新打开 Launcher 后的第一个按键不再被丢弃。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[发布说明]，#link("/docs/launcher")[Launcher 文档]

== Remy'a Screen Capture v0.4.1 #badge("beta", "Beta")

- 在常驻模式下，截图快捷键可能会显示上一次的选区及其操作按钮。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

== Remy'a Screen Capture v0.4.0 #badge("beta", "Beta")

- 新增可选的常驻后台启动模式（`--background`）以及全新的 *启动* 设置页面。
- 更清晰的多显示器预览效果、独立取色器模式、限制在当前显示器范围内的区域拖拽及放大镜旁的光标提示、选区后的快捷 *复制* / *编辑* / *扫描二维码* 操作，以及可停靠的录制工具栏手柄。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

== Remy'a Launcher v0.1.0 #badge("beta", "Beta")

- 从 Dev 正式进入 Beta 阶段，并提供预编译与源码 AUR 软件包（`remya-launcher-bin`、`remya-launcher`）。
- 支持可配置的常驻后台启动（`top.remya.launcher.gui.service`）、直达字符模式（`--characters`）、化学摩尔质量与浓度计算、持久化的网页历史网站图标，以及统一的 MD3E 设置控件。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[发布说明]，#link("/docs/launcher")[Launcher 文档]

== Remy'a Bar v0.3.0 #badge("beta", "Beta")

- 新增天气胶囊与天气预报面板、时钟卡片内的只读 Google 日历和 Google Tasks 集成，以及可选的 Google 账号和头像同步。
- 重新设计的行式布局设置、系统卡片刷新频率/历史选项、重新设计的分组通知（支持选择弹窗位置及清除严重通知操作）、支持按显示器独立调暗且可拖拽的音量/亮度 OSD 滑块，以及快速前往 Launcher 的快捷设置/屏幕快捷键入口。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[发布说明]，#link("/docs/bar")[Bar 文档]

== Remy'a Settings v0.1.0-dev.20261126.0 #badge("dev", "Dev")

- 采用来自 `remya_ui` 的统一 MD3E 选项控件，将摄像头预览依赖与 Core `v0.3.0` 同步，并增加了 NixOS 开发 shell 支持。
- 需要 Core `v0.3.0`。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[发布说明]，#link("/docs/settings")[Settings 文档]

== Remy'a Core v0.3.0 #badge("beta", "Beta")

- 存储在系统密钥环中的共享 Google 账号授权、Google 头像同步，以及在守护进程、D-Bus API 和 CLI 中支持只读 Google 日历与 Google Tasks。
- 支持带安全最低亮度下限的按显示器独立调暗，并在 `remya_ui` 中提供统一的 MD3E 选项控件。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[发布说明]，#link("/docs/core")[Core 文档]

= 2026-11-18

== Remy'a Bar v0.2.1 #badge("beta", "Beta")

- 音量、静音和亮度指示器现可在应用全屏时正常显示。
- 需要 Core `v0.2.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[发布说明]，#link("/docs/bar")[Bar 文档]

== Remy'a Screen Capture v0.3.0 #badge("beta", "Beta")

- 共享的 Material 主题现会在截图、编辑器与设置窗口打开前预先生效。
- 更流畅的图像编辑体验、视频编辑器中的逐帧步进与裁剪、录制控制栏中的音频开关、更快的工具栏拖拽响应，以及避免单个截图步骤卡死应用的超时限制。
- 需要 Core `v0.2.0`。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[发布说明]，#link("/docs/screen-capture")[Screen Capture 文档]

== Remy'a Launcher v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- 首个带版本号的开发预览版：支持应用启动、文件搜索（按名称与内容搜索，含预览与快捷操作）、网页搜索（支持可选的浏览器书签与历史记录）、窗口切换器、计算器、离线表情符号（Emoji 18）与特殊符号以及剪贴板历史。
- 需要 Core `v0.2.0`。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[发布说明]，#link("/docs/launcher")[Launcher 文档]

== Remy'a Bar v0.2.0 #badge("beta", "Beta")

- 状态栏现可置于屏幕顶部或底部（*Bar 设置 → 布局*），并带有平滑的布局切换动画。
- 共享 Material 主题与头像编辑、动画音量和亮度指示器，以及显示器重新连接后的恢复能力。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[发布说明]，#link("/docs/bar")[Bar 文档]

== Remy'a Settings v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- 共享 Material 主题与头像编辑、选择触摸屏所控制的显示器，以及只读查看磁盘加密状态。
- 更可靠地刷新实时系统数值与应用图标。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[发布说明]，#link("/docs/settings")[Settings 文档]

== Remy'a Core v0.2.0 #badge("beta", "Beta")

- 面向所有应用的共享 Material 主题与个人头像、触摸屏到显示器的映射、只读磁盘加密状态、凭据提示超时限制以及应用断线自动重连。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[发布说明]，#link("/docs/core")[Core 文档]

= 2026-11-14

== Remy'a Screen Capture v0.2.0 #badge("beta", "Beta")

- 新增独立的设置窗口，并在打开截图遮罩层时冻结屏幕画面。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[发布说明]

== Remy'a Bar v0.1.0 #badge("beta", "Beta")

- 首个基于 Core 构建的 Beta 版本，配备独立设置窗口以及用于系统事件的屏幕浮层指示器。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[发布说明]

== Remy'a Settings v0.1.0-dev.20261114.0 #badge("dev", "Dev")

- 基于 Core 重构：Settings 现已成为可随时关闭的轻量窗口，并会列出您已安装的 Remy'a 应用。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[发布说明]

== Remy'a Core v0.1.0 #badge("beta", "Beta")

- 共享后台服务的首个 Beta 版本，提供 `remya` 命令行工具与系统更新辅助程序。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[发布说明]

= 2026-11-13

== Remy'a Screen Capture v0.1.0 #badge("beta", "Beta")

- 首个 Beta 版本：支持区域、窗口与滚动截图、标注编辑器、支持实时涂鸦的屏幕录制、视频裁剪与导出以及取色器。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[发布说明]

== Remy'a Settings v0.1.0-dev.20261113.0 #badge("dev", "Dev")

- 打印机管理、Hyprland 窗口规则与会话变量、屏幕浮层指示器位置设置以及 Launcher 剪贴板设置。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[发布说明]

= 2026-11-11

== Remy'a Bar v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- 重启后依然保留的通知历史、CodexBar AI 用量圆环与卡片，以及显示器变更或休眠唤醒后的恢复能力。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[发布说明]

== Remy'a Settings v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- 重新设计的 AI 页面、更多桌面/外观与语言控制项，以及更安全的主题包安装机制。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[发布说明]

= 2026-11-09

== Remy'a Bar v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- 首个开发预览版：为每台显示器提供状态栏，包含工作区、媒体控制、托盘、时钟、电源与资源卡片、NVIDIA GPU 状态以及快捷设置。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[发布说明]

== Remy'a Settings v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- 首个开发预览版，涵盖显示器、背景、电源、输入设备、主题与多任务设置。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[发布说明]
