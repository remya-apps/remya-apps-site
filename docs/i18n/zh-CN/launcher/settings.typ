#import "/components.typ": *

#title[设置]

在 *设置 → Remy'a 应用* 中打开 Launcher 设置，或运行：

#raw("remya_launcher --settings", block: true, lang: "fish")

= 启动方式

选择 *按需启动（On demand）*（关闭窗口即退出，默认）或 *快速启动（Fast startup）*（通过 `top.remya.launcher.gui.service` 让 Launcher 常驻后台，实现瞬间打开）。

= 剪贴板

开启或关闭历史记录、设置未置顶条目的最大数量（1–5000）以及保留天数（1–365）。

= 表情

开启 #kbd("Ctrl") + #kbd("Enter") 直接粘贴到上一个窗口的功能，以及管理最近使用的表情列表。

= 文件

- *搜索*：配置要搜索的文件夹与排除目录。
- *历史*：文件历史是否影响搜索（默认开启）、Launcher 是否记录您打开的内容，以及读取哪些其他工具（默认以 `memy` 读取文件、以 `zoxide` 读取文件夹）。除非您更改写入模式，其他工具的数据仅供读取。您也可以设置 Launcher 自身历史的保留时长，或将其清除。
- *预览*：设置文件预览时加载的字节上限。
- *操作*：自定义用于打开编辑器、终端和文件管理器的命令。

= 更多页面

- *网页*：选择要纳入索引的浏览器配置文件以及默认搜索引擎。
- *应用* 与 *隐藏的应用*：管理哪些应用显示在搜索结果中。
- *主题*：通过 #link("/docs/core")[Remy'a Core] 与其他 Remy'a 应用共享的 Material 主题。

您可以通过 `remya_launcher --settings <page>` 直接打开任意页面，例如 `startup`、`clipboard`、`emoji`、`files-search`、`files-history`、`files-preview`、`files-actions`、`web`、`apps`、`hidden-apps` 或 `material-theme`。
