#import "/components.typ": *

#title[设置]

通过应用启动器中该应用条目的 *Settings* 操作打开 Screen Capture 设置，或直接运行：

#raw("remya_screen_capture --settings", block: true, lang: "fish")

= 截图

保存截图时使用的文件名。默认值为 `Screenshot_{date}_{time}`。名称还可以使用 `{year}`、`{month}`、`{day}`、`{hour}`、`{minute}`、`{second}`、`{width}` 和 `{height}`。名称不能包含 `/`，且最多 200 个字符。

= 录制

设置默认是否录制系统音频、麦克风和鼠标光标。麦克风本身在录制准备栏中选择。

= 取色器

- *取色后操作*：复制并打开、仅复制或仅打开。
- *格式*：默认格式、可循环切换的格式列表以及是否输出大写字符。
- *历史记录*：最多保留多少条取色记录（0–128）。

= 文字识别

- *识别之后*：复制并显示结果、仅复制，或打开面板而不复制。
- *文字版式*：自动、按行、段落或代码。自动会在等宽文字上使用代码，否则使用按行。
- *还原代码符号*：在代码版式中，把连字与全角标点转回 ASCII。
- *模型*：快速、均衡（默认）或精确。模型按需下载。
- *下载源*：Hugging Face 或 ModelScope。若其中一个源无法访问，则改用另一个。

= 启动方式

可在 *快速启动（Fast startup）*（默认）与 *按需启动（On demand）* 之间切换。快速启动会让 Screen Capture 在后台保持就绪状态，使截图/取色遮罩能够瞬间打开。

= 语言

界面语言通过 #link("/docs/core")[Remy'a Core] 与您的其他 Remy'a 应用共享。可从 20 种语言中选择，或保持系统语言。这一选择会应用到每一款 Remy'a 应用。

= 主题

Material 主题通过 #link("/docs/core")[Remy'a Core] 与您的其他 Remy'a 应用共享同步。

#note[
  如果某项已保存的设置无效，Screen Capture 会在捕获开始前于窗口中显示问题。修正该设置后，再次运行同一命令。
]
