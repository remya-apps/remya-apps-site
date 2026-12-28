#import "/components.typ": *

#title[安装与更新]

#app-meta("launcher")

Launcher 需要 #link("/docs/core")[Remy'a Core] `v0.7.0`。请先安装或更新 Core，然后再安装或更新 Launcher。NixOS 模块已包含它。

= 安装

#tabs(
  tab("Arch Linux (AUR)", [
    以预编译二进制包形式安装 Core 和 Launcher：
    #raw("paru -S remya-core-bin remya-launcher-bin", block: true, lang: "fish")
    或从源码构建：
    #raw("paru -S remya-core remya-launcher", block: true, lang: "fish")
    安装必需的系统软件包以及可选辅助工具（`ripgrep` 用于搜索文件内容；`wl-clipboard` 用于启用 *复制文件* 操作）：
    #raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    将 Launcher 的发布版本添加到系统 `flake.nix` 的 inputs，并将其模块加入 `modules` 列表。该模块已包含匹配的 Core，因此您无需自行添加 Core：
    #nix-install("launcher")
    然后使用您自己的主机名重新构建：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    `ripgrep`、`wl-clipboard` 以及其他辅助工具已随软件包提供。
  ]),
  tab("其他 Linux（发布归档包）", [
    请先安装 Core `v0.7.0`，然后从 #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub Releases] 下载 `remya_launcher-0.5.0-linux-x86_64.tar.zst` 和 `SHA256SUMS`，并运行以下命令：
    #archive-install("launcher")
    请确保系统中已安装 `gtk-layer-shell` 与 `inter-font`；如需文件内容搜索与 *复制文件* 功能，请一并安装 `ripgrep` 与 `wl-clipboard`。
  ]),
)

= 启用后台辅助服务

Launcher 使用用户后台服务来保持已安装应用列表最新、记录剪贴板历史，并在 #link("/docs/launcher/settings")[设置] 中启用 *快速启动（Fast startup）* 时提前预热窗口。安装脚本与 NixOS 模块会自动启用这些服务。在其他安装方式下，您也可以手动启用：

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= 配置快捷键绑定

用 `remya_launcher --settings shortcuts` 打开 *快捷键*，并在那里录制桌面快捷键。单独轻按 Super 会保存为松开时触发的快捷键。您也可以在 Hyprland（`~/.config/hypr/hyprland.lua`）中手动添加同样的绑定。单独轻按一下 #kbd("Super") 即可打开或关闭 Launcher，按下 #kbd("Super") + #kbd("V") 可打开剪贴板历史：

```lua
local launcher = '"$HOME/.local/bin/remya_launcher"'
local toggle = hl.dsp.exec_cmd(launcher .. " --toggle")

for _, key in ipairs({ "SUPER_L", "SUPER_R" }) do
    hl.unbind("SUPER + " .. key)
    hl.bind(key, toggle, { release = true, description = "Remya: Toggle launcher" })
end

hl.bind("SUPER + V", hl.dsp.exec_cmd(launcher .. " --clipboard"),
    { description = "Remya: Open clipboard history" })
```

#tip[
  在 NixOS 上以及使用 AUR 软件包时，Launcher 已在 `PATH` 中。请将第一行改为 `local launcher = "remya_launcher"`。
]

在 Launcher 内部操作和移动的快捷键请参阅 #link("/docs/launcher/search")[搜索与启动] 页面。这些组合是默认值，您可以在该快捷键页面中更改它们。

= 更新

使用您的 AUR 助手进行更新（例如 `paru -Syu`），或使用新版本归档包重复安装步骤。请始终先更新 Core，再更新 Launcher。

在 NixOS 上，修改 `flake.nix` 中发布 URL 的版本并重新构建。如果您使用多款 Remy'a 应用，请一并更新，以便它们共享同一个 Core。
