#import "/components.typ": *

#title[安装与更新]

#app-meta("settings")

Settings 需要 #link("/docs/core")[Remy'a Core `v0.5.0`]。请先安装或更新 Core。NixOS 模块已包含它。

= 安装

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    将 Settings 的发布版本添加到系统 `flake.nix` 的 inputs，并将其模块加入 `modules` 列表。该模块已包含匹配的 Core，因此您无需自行添加 Core：
    #nix-install("settings")
    然后使用您自己的主机名重新构建：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    NixOS 通过您的系统配置管理系统更新与系统级变更，因此需要管理员权限的 Settings 控件不可用。
  ]),
  tab("其他 Linux（发布归档包）", [
    请先安装 Core `v0.5.0`，然后从 #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[GitHub Releases] 下载 `remya_settings-0.1.0-dev.20261214.0-linux-x86_64.tar.zst` 和 `SHA256SUMS`，并运行：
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

在 NixOS 上，修改 `flake.nix` 中发布 URL 的版本并重新构建。如果您使用多款 Remy'a 应用，请一并更新，以便它们共享同一个 Core。
