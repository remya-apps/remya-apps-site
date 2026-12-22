#import "/components.typ": *

#title[快速开始]

Remy'a Apps 是一套专为 Hyprland 打造的 Material Design 3 Expressive 桌面应用套件。每款应用都可以独立安装和运行，您可以按需选择。

= 包含的应用

- #link("/docs/bar")[*Bar*] — 集成工作区、媒体控制、系统监控、计时器、暂存架、AI 用量、通知、音量与亮度屏幕浮层（OSD）以及快捷设置的状态栏。
- #link("/docs/screen-capture")[*Screen Capture*] — 集截图（含滚动长截图，可自动或手动滚动，以及当前屏幕）、离线文字识别、二维码扫描、标注编辑器、带裁剪功能的录屏、取色器以及屏幕标尺于一体。
- #link("/docs/launcher")[*Launcher*] — 键盘优先的启动器，支持启动应用、搜索文件、网页搜索、切换窗口、计算器（含日期与货币）、表情与符号以及剪贴板历史。
- #link("/docs/settings")[*Settings*] — 桌面系统设置中心，同时提供直达所有已安装 Remy'a 应用设置的快捷入口。

每款应用也都需要 *Remy'a Core*。您无需像上面这些应用一样单独挑选它：它是一个共享的轻量后台服务，在安装任意应用时会自动随附安装一次，负责在各应用之间同步主题、账号和设置。详情请参阅 #link("/docs/core")[Core 文档]。

= 运行环境要求

- 64 位 PC（`x86_64`）上的 Arch Linux、NixOS 或其他 Linux 发行版。
- Hyprland 桌面会话。
- 在 Arch Linux 上，需要 AUR 助手（例如 `paru` 或 `yay`）。在 NixOS 上，需要基于 flake 的系统配置。在其他发行版上，从可下载的发布归档包安装。

= 成熟度说明

#note[
  本套件仍处于早期发展阶段，各应用的成熟度不尽相同。Core、Bar、Screen Capture 与 Launcher 目前为 *Beta*。Settings 为 *Dev* 预览版。使用过程中可能会遇到细节不完善之处，并且请务必先安装或更新 Core，再安装或更新各个应用。
]

= 下一步

- #link("/docs/start/install")[安装] 您需要的应用。
- 阅读 #link("/docs/start/release-notes")[发布说明]，了解近期更新内容。
