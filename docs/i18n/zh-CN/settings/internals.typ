#import "/components.typ": *

#title[内部机制]

= 技术栈

Flutter 3.50.2、Rust 2024、PipeWire 与 GStreamer。UI 组件来自共享的 `remya_ui` 软件包。

= 与 Core 的关系

Settings 是一个可随时退出的 Flutter 进程。#link("/docs/core")[Remy'a Core]（`remyad`）负责系统状态协调、数据校验、提权与持久化，因此关闭 Settings 会立即释放其 GUI 内存，而不会中断任何后台服务。

- *Core 驱动的设置目录*：Settings 通过 `top.remya.Core1` 会话 D-Bus 接口读取 `Get("catalog")`、`Get("page:<id>")` 和 `Search`，而不是在自身打包一份静态页面副本。
- *冲突处理*：当已托管功能的已保存配置与实时系统回读不一致时，Settings 会同时呈现两个值，并由 *采用系统设置（Adopt system）* 或 *应用已保存设置（Apply saved）* 完成双向解决。
- *系统更新*：系统更新页面通过 Core 的特权辅助程序 `remya-core-update` 执行操作。

= Remy'a 应用目录

该目录列出以下位置中以 JSON 文件注册的所有应用：

- `$XDG_DATA_HOME/remya/apps/*.json`
- `<XDG_DATA_DIRS>/remya/apps/*.json` — 例如系统级软件包使用的 `/usr/share/remya/apps/*.json`。

选择某个应用会调用 `OpenApp`，进而启动该应用的 `--settings` 窗口。Bar、Launcher 与 Screen Capture 各自管理其应用偏好设置。

= 系统集成

已实现的页面驱动以下系统组件：

#table(
  columns: 2,
  table.header([功能领域], [底层实现]),
  [夜间模式], [`hyprsunset`],
  [空闲策略], [`hypridle`],
  [壁纸], [`hyprpaper`],
  [网络], [NetworkManager],
  [摄像头预览], [PipeWire、GStreamer 1.28+],
  [磁盘卷加密状态], [UDisks2（只读）],
  [打印机], [CUPS],
  [默认应用、自启动], [MIME 关联、XDG 自启动条目],
  [通行密钥], [libfido2（USB FIDO2）。密钥需要凭据管理、PIN，以及桌面对其 hidraw 设备的访问权限。],
  [信息亭预览], [在临时用户会话中的 `cage`。],
  [文件索引], [LocalSearch（Tracker 3 索引器设置）。],
  [共享字体与格式], [`remya/shared/typography.toml` 与 `formats.toml`。],
)

= 窗口规格

桌面条目为 `top.remya.settings`（`gtk-launch top.remya.settings`）。Settings 默认请求 1280 × 720 逻辑像素窗口（最小 360 × 600），具体尺寸仍受 Hyprland 平铺规则约束。
