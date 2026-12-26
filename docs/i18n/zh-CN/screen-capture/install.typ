#import "/components.typ": *

#title[安装与更新]

#app-meta("screen-capture")

Screen Capture 需要 #link("/docs/core")[Remy'a Core] `v0.6.0`。请先安装或更新 Core，然后再安装或更新 Screen Capture。NixOS 模块已包含它。

= 安装

#tabs(
  tab("Arch Linux (AUR)", [
    以预编译二进制包形式安装 Core 和 Screen Capture：
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
    或从源码构建：
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
    安装所需的系统软件包（第二行仅在需要录屏与视频编辑器时安装）：
    #raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    将 Screen Capture 的发布版本添加到系统 `flake.nix` 的 inputs，并将其模块加入 `modules` 列表。该模块已包含匹配的 Core，因此您无需自行添加 Core：
    #nix-install("screen-capture")
    然后使用您自己的主机名重新构建：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    截图、录屏与视频裁剪所需的工具已随软件包提供。
  ]),
  tab("其他 Linux（发布归档包）", [
    请先安装 Core，然后从 #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[GitHub Releases] 下载 `remya_screen_capture-0.7.1-linux-x86_64.tar.zst` 和 `SHA256SUMS`，并运行以下命令：
    #archive-install("screen-capture")
    请确保您的发行版已安装 `grim`、`wl-clipboard`、`gtk-layer-shell`、`wayland`、`inter-font` 和 `fontconfig`；如需使用录屏和视频裁剪功能，还需安装 `gpu-screen-recorder`、`ffmpeg`、`mpv` 和 `libepoxy`。
  ]),
)

= 配置快捷键绑定

将以下配置添加到您的 Hyprland 配置文件（`~/.config/hypr/hyprland.lua`），即可通过快捷键打开 Screen Capture：

```lua
-- 截图
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("remya_screen_capture"))

-- 屏幕录制（再次按下停止录制）
hl.bind("SUPER + R", hl.dsp.exec_cmd("remya_screen_capture record"))

-- 取色器
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("remya_screen_capture color"))

-- 当前屏幕、文字与二维码
hl.bind("Print", hl.dsp.exec_cmd("remya_screen_capture screen"))
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("remya_screen_capture text"))
hl.bind("SUPER + SHIFT + Q", hl.dsp.exec_cmd("remya_screen_capture qr"))

-- 屏幕标尺
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("remya_screen_capture ruler"))
```

#tip[
  如果按下快捷键没有任何反应，可能是 Hyprland 未能找到可执行文件。请将 `remya_screen_capture` 替换为完整路径 `~/.local/bin/remya_screen_capture`。
]

#table(
  columns: 2,
  table.header([快捷键], [功能]),
  [#kbd("Super") + #kbd("Shift") + #kbd("S")], [开始截图。],
  [#kbd("Super") + #kbd("R")], [选择录制区域，或停止当前正在进行的录制。],
  [#kbd("Super") + #kbd("Shift") + #kbd("C")], [打开取色器。],
  [#kbd("Print")], [捕获指针所在的屏幕。],
  [#kbd("Super") + #kbd("Shift") + #kbd("T")], [从区域或窗口复制文字。],
  [#kbd("Super") + #kbd("Shift") + #kbd("Q")], [扫描区域或窗口中的二维码。],
  [#kbd("Super") + #kbd("Shift") + #kbd("M")], [使用屏幕标尺测量。],
)

应用内的快捷键已分别列在 #link("/docs/screen-capture/screenshots")[截图]、#link("/docs/screen-capture/recording")[录屏]、#link("/docs/screen-capture/color-picker")[取色器] 与 #link("/docs/screen-capture/ruler")[屏幕标尺] 页面中。

= 更新

升级前，请先结束正在进行的录制并关闭 Screen Capture。如果快速启动正在运行，请用 `systemctl --user stop top.remya.screen_capture.gui.service` 停止它。安装程序会在活动的图形会话中再次启动该服务。请先安装或更新 Core `v0.6.0`。

使用您的 AUR 助手进行更新（例如 `paru -Syu`），或使用新版本归档包重复上述安装步骤。

在 NixOS 上，修改 `flake.nix` 中发布 URL 的版本并重新构建。如果您使用多款 Remy'a 应用，请一并更新，以便它们共享同一个 Core。
