#import "/components.typ": *

#title[安装与更新]

#app-meta("settings")

Settings 需要 #link("/docs/core")[Remy'a Core `v0.4.0`]。请先安装或更新 Core。

= 安装

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("其他 Linux（发布归档包）", [
    请先安装 Core `v0.4.0`，然后从 #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[GitHub Releases] 下载 `remya_settings-0.1.0-dev.20261204.0-linux-x86_64.tar.zst` 和 `SHA256SUMS`，并运行：
    #archive-install("settings")
  ]),
)

#note[
  *蓝牙与设备* 下的摄像头预览功能需要 `pipewire` 以及 1.28 或更高版本的 `gstreamer`（含基础插件）。
]

= 打开 Settings

从应用菜单启动 *Remy'a Settings*，或运行：

#raw("remya_settings", block: true, lang: "fish")

您也可以使用 `gtk-launch top.remya.settings`。

= 配置快捷键绑定

您还可以在 `~/.config/hypr/hyprland.lua` 中添加快捷键，随时随地打开 Settings：

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= 更新

如果您通过 AUR 安装，只需按常规方式使用 AUR 助手更新即可。请始终先更新 Core，再更新 Settings。
