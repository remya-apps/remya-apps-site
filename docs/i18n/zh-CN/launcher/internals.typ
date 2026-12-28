#import "/components.typ": *

#title[配置与内部机制]

= 设置页面

为 `remya_launcher --settings <page>` 注册的页面（同样显示在 *设置 → Remy'a 应用* 下）：

#table(
  columns: 2,
  table.header([页面 ID], [选项]),
  [`startup`], [启动模式：*按需启动*（关闭即退出）或 *快速启动*（后台常驻窗口）。],
  [`shortcuts`], [用于切换、剪贴板与字符的桌面快捷键，以及应用内快捷键覆盖。],
  [`language`], [共享界面语言。同一选择会应用到每一款 Remy'a 应用。],
  [`clipboard`], [启用历史记录、最大未置顶条目数（1–5000）、保留天数（1–365）。],
  [`emoji`], [`Ctrl+Enter` 粘贴到上一个 Hyprland 窗口；最近使用的表情列表。],
  [`files-search`], [搜索根目录与排除目录。],
  [`files-history`], [外部历史来源（local、XBEL、`zoxide`、`memy`）。],
  [`files-preview`], [文件预览字节上限。],
  [`files-actions`], [自定义编辑器、终端与文件管理器命令。],
  [`web`], [启用的浏览器配置文件与默认搜索引擎。],
  [`apps`、`hidden-apps`], [应用列表与已隐藏的应用。],
  [`material-theme`], [通过 Core 同步的共享 Material 主题。],
)

= systemd 用户服务

#table(
  columns: 2,
  table.header([服务单元], [职责]),
  [`top.remya.launcher.apps.service`], [后台已安装应用索引服务。],
  [`top.remya.launcher.clipboard.service`], [Wayland 剪贴板监听器（`remya-launcher-clipboard`）。],
  [`top.remya.launcher.gui.service`], [用于瞬间呼出的预热常驻 GUI（`--background`），受 `resident-startup` 偏好设置控制。],
)

= 剪贴板守护进程

- *存储*：SQLite 数据库位于 `$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3`。
- *上限*：默认最多 500 条未置顶条目、保留 30 天（已置顶条目豁免）；选区内容最大 64 MiB；解码后的图片最高 2400 万像素（PNG、JPEG、WebP、GIF、BMP）；超过 20 MB 的图片仅保存缩略图。
- *敏感条目*：在内存中隐藏保存最多 45 秒，绝不写入磁盘。
- *策略同步*：通过 D-Bus（`top.remya.Core1`）从 Core 读取设置；若 Core 不可用或返回无效设置，捕获与清理会自动暂停。
- *已知限制*：`wlr-data-control` 不会报告来源应用信息，因此无法可靠实现按应用标记或排除列表功能。

= 搜索后端

- *文件*：内容搜索使用 `ripgrep`；*复制文件* 操作使用 `wl-clipboard` 中的 `wl-copy`。
- *网页*：基于 Firefox 与 Chromium 历史及书签的本地索引（附带持久化网站图标），仅针对用户主动勾选的配置文件构建。
- *计算器*：基于 `fend-core`，支持化学摩尔质量与浓度换算、分组与自然语言日期，以及在缺失或过期时每次会话刷新一次的 ECB 汇率。固定的计算类型与固定的历史记录随历史一同保存。
- *字符*：离线内置 7 种语言的 Emoji 18.0 数据。符号目录按同一结构生成，并使用同一套搜索。符号还会索引 Unicode NamesList 别名、Typst 与 Julia/LaTeX 名称，以及整理过的日常同义词。精确的符号关键词会排在部分匹配的表情之前。

= 依赖项

- *必需*：Remy'a Core `v0.7.0`、`gtk-layer-shell`、`inter-font`。
- *可选*：`ripgrep`、`wl-clipboard`。

= 技术栈

Flutter 3.50.2、Rust 2024、SQLite 与 gtk-layer-shell。采用 PolyForm Noncommercial 1.0.0 许可证分发。

从源码构建见 #link("/docs/launcher/development")[开发]。

源码仓库：#link("https://github.com/remya-apps/remya-launcher")[remya-apps/remya-launcher]。
