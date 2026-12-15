#import "/components.typ": *

#title[更新日志]

= v0.1.0-dev.20261214.0 #release-date("2026-12-14") #badge("dev", "Dev")

- 颜色与主题中的浅色与深色共享代码主题。Remy'a 应用使用同一选择进行语法高亮。
- 当已保存设置与系统不一致时，提示更简洁，其中的操作对齐排列。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[GitHub 发布页面]

= v0.1.0-dev.20261204.0 #release-date("2026-12-05") #badge("dev", "Dev")

- USB 安全密钥上的通行密钥、只运行一个应用的信息亭页面，以及共享的字体、时间与日期偏好。
- 搜索结果以及当前分类中页面的键盘导航。
- 声音设备会显示配置文件与端口。AppImage 更新可以遵循版本模式、包含预发布版本，并在匿名请求受限时使用 GitHub CLI 登录。
- 显示器设置分为排列、亮度与色彩、缩放与布局，以及高级色彩。电源中已移除锁屏计时。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[GitHub 发布页面]

= v0.1.0-dev.20261126.0 #release-date("2026-11-26") #badge("dev", "Dev")

- 使用 `remya_ui` 在各设置页面统一采用了 Material Design 3 Expressive 分段按钮与选项列表控件。
- 与 Remy'a Core 同步了摄像头预览依赖，并新增 NixOS 调试环境（`shell.nix`）。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[GitHub 发布页面]

= v0.1.0-dev.20261118.0 #release-date("2026-11-18")

- 共享 Material 主题与个人头像编辑，并与 Bar 保持同步。
- 在 *蓝牙与设备* 下支持选择触摸屏所控制的显示器。
- 查看每个磁盘卷是否已加密（只读）。
- 提高实时系统数值刷新的可靠性，新增设置列表加载失败时的恢复机制，以及应用图标加载缓慢时的重试机制。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[GitHub 发布页面]

= v0.1.0-dev.20261114.0 #release-date("2026-11-14")

- 基于 #link("/docs/core")[Remy'a Core] `0.1.0` 重构：Settings 成为一个轻量级窗口，并列出您已安装的 Remy'a 应用。（#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[发布说明]）

= v0.1.0-dev.20261113.0 #release-date("2026-11-13")

- 打印机管理、Hyprland 窗口规则与会话变量、屏幕浮层指示器位置以及 Launcher 剪贴板设置。（#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[发布说明]）

= v0.1.0-dev.20261111.0 #release-date("2026-11-11")

- 重新设计的 AI 页面、更多外观与语言控件，以及更安全的主题包安装机制。（#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[发布说明]）

= v0.1.0-dev.20261109.0 #release-date("2026-11-09")

- 面向 Arch Linux 与 Hyprland 的首个开发预览版，包含显示器、背景、电源、输入设备、主题与多任务设置控件。（#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[发布说明]）
