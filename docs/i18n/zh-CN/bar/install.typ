#import "/components.typ": *

#title[安装与更新]

#app-meta("bar")

#note[
  Bar `v0.4.1` 需要 #link("/docs/core")[Remy'a Core] `v0.4.0`。请先安装或更新 Core，然后再安装或更新 Bar。
]

= 安装

#tabs(
  tab("Arch Linux (AUR)", [
    以预编译二进制包形式安装 Core 和 Bar：
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
    或从源码构建：
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("其他 Linux（发布归档包）", [
    请先安装 Core，然后从 #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[GitHub Releases] 下载 `remya_bar-0.4.1-linux-x86_64.tar.zst` 和 `SHA256SUMS`。校验下载文件、解压并运行安装脚本：
    #archive-install("bar")
  ]),
)

如需查看 NVIDIA 显卡的 GPU 用量，请一并安装 `nvidia-utils`。如需使用 AI 订阅额度圆环，请安装 `codexbar-cli`。这两项均为可选依赖。

= 开机自动启动

安装完成后，每当您登录图形会话时，Bar 都会自动启动。如需关闭自启并立即停止 Bar：

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

如需重新启用自启：

#raw("systemctl --user enable --now top.remya.bar.service", block: true, lang: "fish")

= 配置快捷键绑定

要通过键盘控制 Bar，请将以下绑定添加到您的 Hyprland 配置文件（`~/.config/hypr/hyprland.lua`），以便按键时打开快捷设置并显示音量、亮度浮层。每条绑定只是向 Bar 发送对应的按键信号。

#kbd("Super") + #kbd("A") 可切换快捷设置侧边栏的开关。键盘上的媒体键和亮度键可以调节音量与亮度并显示 Bar 浮层；它们在锁屏状态下同样有效，且长按音量或亮度键会连续调节。您也可以直接用鼠标拖拽音量和亮度浮层中的滑块。

```lua
local barShortcutSignal = 'gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.'

-- 切换快捷设置侧边栏
hl.bind(
    "SUPER + A",
    hl.dsp.exec_cmd(barShortcutSignal .. 'ToggleSidebar "$HYPRLAND_INSTANCE_SIGNATURE"')
)

-- 音量与亮度快捷键绑定
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeMute "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true }
)
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
```

== 平滑的面板动画

通知面板和快捷设置侧边栏自带动画效果。请添加以下规则，避免 Hyprland 自身的打开动画叠加其上导致画面挤压或过冲：

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

您可以在 #link("/docs/bar/settings")[设置] 中调整音量和亮度的调节步进值。

= 更新

如果您通过 AUR 安装，只需按常规方式使用 AUR 助手更新即可。请始终先更新 Core，再更新 Bar。
