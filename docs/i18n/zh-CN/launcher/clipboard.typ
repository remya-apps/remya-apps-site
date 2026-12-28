#import "/components.typ": *

#title[剪贴板历史]

按下 #kbd("Super") + #kbd("V")（见 #link("/docs/launcher/install#set-up-keyboard-bindings")[配置快捷键绑定]）、#kbd("Ctrl") + #kbd("6") 或输入 `;`，即可浏览您复制过的所有内容。#kbd("Ctrl") + #kbd("6") 是默认值，可以在 #link("/docs/launcher/settings")[快捷键] 中更改。只要后台辅助服务处于启用状态（见 #link("/docs/launcher/install")[安装]），剪贴板历史就会持续在后台记录。

= 保留内容与上限

- 默认保留最多 500 条记录，最长保留 30 天。已置顶的条目永远不会被自动清理。
- 文本及其他选区内容支持最大 64 MiB。
- 图片（PNG、JPEG、WebP、GIF、BMP）支持最高 2400 万像素；超过 20 MB 的图片仅保留缩略图。

您可以在 #link("/docs/launcher/settings")[设置] 中修改保留上限或关闭剪贴板历史。

= 隐私保护

- 由源应用标记为敏感的条目会被隐藏，仅在内存中保留最多 45 秒，绝不会写入磁盘。
- 如果 #link("/docs/core")[Remy'a Core] 未在运行，剪贴板历史会暂停记录与清理，直至 Core 恢复运行。

= 已知限制

Launcher 无法获知是哪个应用复制了条目。因此，历史条目不会按来源应用标记，也无法将特定应用排除在剪贴板历史之外。
