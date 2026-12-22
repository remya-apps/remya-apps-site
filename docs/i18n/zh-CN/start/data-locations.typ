#import "/components.typ": *

#title[数据位置]

Remy'a 遵循 XDG 基本目录规范。系统仅采用绝对路径的 XDG 环境变量；相对路径值会回退至 `$HOME` 下的默认目录。

#table(
  columns: 2,
  table.header([用途], [默认路径]),
  [系统设置], [`~/.config/remya/system/`（首次保存自动亮度后包含 `auto-brightness.toml`）],
  [共享主题、时间与日期格式、字体、强调色、Google 账号与 AI 配置], [`~/.config/remya/shared/`],
  [应用偏好设置（由 Core 管理）], [`~/.config/remya/<app>/settings.toml`],
  [应用偏好设置注册文件], [`~/.local/share/remya/apps/<id>.json`],
  [守护进程状态与 SQLite 数据库], [`~/.local/state/remya/`（摄像头测量在恢复摄像头期间，Core 可能短暂保留 `auto-brightness-camera.json`）],
  [缓存（头像、预览图、日历）], [`~/.cache/remya/`],
)

= 常驻服务

以下服务在 `systemd` 用户会话中运行，并绑定到 `graphical-session.target`：

- `top.remya.core.service` — Core 守护进程，同时提供 `top.remya.Core1` 会话 D-Bus 服务。
- `top.remya.bar.service` — Remy'a Bar。
- `top.remya.launcher.apps.service`、`top.remya.launcher.clipboard.service` 与 `top.remya.launcher.gui.service` — Launcher 的应用索引、Wayland 剪贴板历史以及可选的常驻 GUI 服务。

请始终先安装或升级 Core 再操作其他应用，以确保共享模式定义和 `top.remya.Core1` 接口保持兼容。完整的设置模型和 API 详情请参阅 #link("/docs/core")[Core 文档]。
