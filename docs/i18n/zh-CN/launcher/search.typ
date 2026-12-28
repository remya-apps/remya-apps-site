#import "/components.typ": *

#title[搜索与启动]

Launcher 分为多个 *作用域（Scopes）*。您可以通过 #kbd("Ctrl") + 数字键在它们之间切换，或直接输入对应的前缀字符，双手无需离开主键盘输入区。本页的按键组合是默认值。除 #kbd("Alt") + #kbd("1")–#kbd("9")、前缀字符、#kbd("Right") 补全以及网页引擎的 #kbd("Tab") 外，您可以在 #link("/docs/launcher/settings")[快捷键] 中更改它们。

#table(
  columns: 3,
  table.header([作用域], [快捷键], [前缀]),
  [全部（默认）], [#kbd("Ctrl") + #kbd("1")], [—],
  [应用], [#kbd("Ctrl") + #kbd("2")], [—],
  [文件], [#kbd("Ctrl") + #kbd("3")], [`/` 或 `~`],
  [网页], [#kbd("Ctrl") + #kbd("4")], [`?`],
  [#link("/docs/launcher/calculator")[计算器]], [#kbd("Ctrl") + #kbd("5")], [`=`],
  [#link("/docs/launcher/clipboard")[剪贴板]], [#kbd("Ctrl") + #kbd("6")], [`;`],
  [窗口], [#kbd("Ctrl") + #kbd("7")], [`#`],
  [#link("/docs/launcher/emoji")[字符（表情与符号）]], [#kbd("Ctrl") + #kbd("8")], [`:`],
)

使用 #kbd("Ctrl") + 数字键切换作用域时，会保留您已经输入的内容。前缀字符仍会切换作用域，并且不会留在输入框中。

= 全部与应用

默认的 *全部* 作用域会搜索已安装的应用，同时展示即时计算结果、最多 3 条匹配文件、最多 3 条网页结果，并可直接打开您输入的 URL。*应用* 作用域专注于已安装的应用程序；如果没有匹配的应用，它会从本地软件包元数据中推荐可安装的软件包。

- #kbd("Enter") 启动所选应用。
- #kbd("Ctrl") + #kbd("Right") 展开该应用已打开的窗口与更多操作。
- 即时计算与您直接输入的 URL 会固定显示在顶部。像 `3 days ago` 或 `today - (2 weeks + 3 days)` 这样明确的日期运算也会出现在那里。单独的日期如 `today` 或 `Mar 20` 则不会。
- 右键点击一条结果可打开它的操作。应用、文件、网页、计算器与剪贴板行使用同一菜单。
- 在混合列表中，应用保留各自的图标。文件使用方形，网页使用圆形，命令使用曲奇形。

= 文件

- 按文件名搜索，并可按 #kbd("Right") 自动补全路径。
- #kbd("Ctrl") + #kbd("G") 在文件内容中搜索。
- 使用 `ext:md` 或 `in:~/Documents` 等筛选条件缩小搜索范围。
- 右侧可实时预览选中的文件（包括 SVG 与位图），按 #kbd("Ctrl") + #kbd("K") 打开快捷操作菜单。文件与文件夹图标来自共享的 Material 图标集。
- 可选包含来自 Launcher 自身历史、桌面最近使用文件列表、`zoxide` 或 `memy` 的最近文件。

#showcase("/showcase/launcher/launcher-files.svg", "结果旁带有预览的文件作用域", caption: [文件搜索会在结果旁显示预览，包括图片。])

= 网页

- 搜索 Firefox 与 Chromium 的书签和历史记录，跨会话保留网站图标。此功能默认关闭，直到您在 #link("/docs/launcher/settings")[设置] 中选择要包含的浏览器配置文件。
- 使用 #kbd("Alt") + #kbd("1")–#kbd("6") 快速打开常用网站。
- 输入搜索引擎关键词并加空格，例如 `gh ` 搜索 GitHub、`aw ` 搜索 ArchWiki、`yt ` 搜索 YouTube。选中引擎后，按 #kbd("Tab") 可循环切换引擎；当输入为空时按 #kbd("Backspace") 可移除引擎标签。
- #kbd("Right") 采纳 URL 补全，#kbd("Enter") 打开输入的网址或选中项，#kbd("Ctrl") + #kbd("Enter") 则改为执行网页搜索。
- #kbd("Ctrl") + #kbd("K") 提供更多操作：在隐私窗口中打开、复制 URL 或 Markdown 链接、置顶或隐藏。

= 窗口

按标题或所属应用筛选当前打开的 Hyprland 窗口。

- #kbd("Enter") 聚焦并切换到该窗口。
- #kbd("Ctrl") + #kbd("Enter") 将该窗口移动到您当前所在的工作区。
