#import "/components.typ": *

#title[概览]

Remy'a Launcher 是一款面向 Hyprland、以键盘为核心的启动器。只需一个搜索框，就能查找应用、文件、浏览器书签与历史记录以及打开的窗口，同时兼作计算器、表情选择器和剪贴板历史工具。

#warning[
  Launcher 目前处于 *Beta* 阶段。它需要同时安装 #link("/docs/core")[Remy'a Core]，且快捷键或部分行为仍可能继续演进。
]

#showcase("/showcase/launcher/launcher-all.svg", "混合应用、文件与计算结果的 Launcher 搜索", caption: [一个搜索框会把应用、文件、页面与计算结果排在一起。])

= 核心亮点

- *应用与窗口*：启动应用、跳转至已打开的窗口，或在 Hyprland 窗口之间切换。
- *文件*：按文件名或文件内容搜索，带有共享文件图标、实时预览（包括 SVG 与位图）以及快捷操作。
- *网页*：打开来自 Firefox 与 Chromium 的书签和历史记录（需主动开启），或通过关键词进行网页搜索。
- *计算器*：支持数学运算、单位换算、化学计算、分组与口语化日期、时区转换与汇率换算，全部在本地完成。缺失或过期的汇率会在每次会话中刷新一次。可以固定一种计算类型，也可以固定历史记录，使它们在 Launcher 重新打开后仍然保留。
- *字符（表情与符号）*：完整内置支持 7 种语言的 Emoji 18.0 表情库及常用符号，支持按名称离线搜索，包括日常名称与 LaTeX 名称。
- *剪贴板历史*：记录您复制过的所有内容（含图片），并支持置顶保护。
- *可选快速启动*：让 Launcher 常驻后台，实现瞬间呼出。
- *您的语言与快捷键*：界面跟随共享的 Remy'a 语言。桌面快捷键与应用内快捷键可以在设置中更改。下面的组合是默认值。

所有功能均可纯键盘操作：通过 #kbd("Ctrl") + #kbd("1")–#kbd("8") 或单字符前缀即可切换搜索范围。使用这些快捷键切换作用域时，当前查询会保留。

= 快速开始

+ #link("/docs/launcher/install")[安装 Launcher] 并在 Hyprland 中 #link("/docs/launcher/install#set-up-keyboard-bindings")[配置快捷键]。
+ 学习如何 #link("/docs/launcher/search")[搜索与启动]。
+ #link("/docs/launcher/benchmark")[性能测试] 测量本版本两种启动模式的耗时，以及常驻内存。
