#import "/components.typ": *

#title[安装]

在 Arch Linux 上，所有应用都可以通过 Arch User Repository（AUR）安装；在 NixOS 上可以通过 flake 安装；在其他 Linux 发行版上，可以通过发布归档包安装。每款应用都会拉取 Core 作为依赖——请先安装或更新 Core，以确保各应用保持兼容。

= 当前版本

#release-table()

= 安装命令

#tabs(
  tab("Arch Linux (AUR)", [
    以预编译二进制包形式安装 Core、Bar、Screen Capture 和 Launcher：
    #raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin remya-launcher-bin", block: true, lang: "fish")
    或从源码构建相同的 Beta 版本：
    #raw("paru -S remya-core remya-bar remya-screen-capture remya-launcher", block: true, lang: "fish")
    若要体验最新的 Settings 开发预览版与 Core：
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
    如果您安装了 Launcher，请启用其后台应用索引与剪贴板历史服务：
    #raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    每个发布版本都包含面向 `x86_64` 的 NixOS 模块。将您需要的应用添加到系统的 `flake.nix`。每个模块都已包含匹配的 Core：
    #nix-install("bar", "screen-capture", "launcher")
    然后使用您自己的主机名重新构建：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    后台服务会在下一次图形会话时启动。更新时，请同时修改每一个 Remy'a URL 中的版本，使各应用继续共享同一个 Core，然后重新构建。Settings 是开发预览版，请参阅 #link("/docs/settings/install")[其单独的 NixOS 步骤]。
  ]),
  tab("其他 Linux（发布归档包）", [
    请先从上方表格中的链接下载 Core 的 `.tar.zst` 归档包及其 `SHA256SUMS` 文件，然后再下载各应用的对应文件。校验并依次安装：
    #archive-install("core")
    您需要预先安装 `tar`、`zstd` 和 `python`。如果您通过此方式安装 Core 并希望同时启用系统更新辅助程序，请在同一目录中额外运行 `sudo python tool/install_system_updater.py`。
  ]),
)

#tip[
  AUR 中的 Core 软件包（`remya-core` 与 `remya-core-bin`）已自带系统更新辅助程序。部分应用需要额外的系统软件包，例如 `gpu-screen-recorder`、`ffmpeg`、`mpv` 或 `ripgrep`——各应用的安装页面会详细列出。
]

= 后台服务

套件中的部分组件会在登录后保持在后台运行，使应用能快速开启并保持状态同步：

- *Core* — 始终运行；负责在所有应用之间共享主题、账号与设置。
- *Bar* — 状态栏本身即作为后台服务运行。
- *Launcher* — 可选的辅助服务负责维护应用列表与剪贴板历史（可通过 *Arch Linux (AUR)* 标签页中的命令启用，在 NixOS 上则会自动启用），此外还提供可选的常驻 GUI 服务以加快启动速度。
- *Screen Capture* — 可选的常驻模式（`--background`）可让应用在后台保持就绪。

这些服务随图形会话一同启动，因此您的系统需要正常的 `systemd` 用户会话（Arch Linux 与 NixOS 上的默认配置）。

= 配置快捷键绑定

Bar、Screen Capture、Launcher 与 Settings 的 Hyprland 快捷键绑定配置位于各应用安装指南的最后一步：

- #link("/docs/bar/install")[Bar 安装与快捷键配置]
- #link("/docs/screen-capture/install")[Screen Capture 安装与快捷键配置]
- #link("/docs/launcher/install")[Launcher 安装与快捷键配置]
- #link("/docs/settings/install")[Settings 安装与快捷键配置]

= 各应用安装页面

- #link("/docs/core/install")[Core]
- #link("/docs/bar/install")[Bar]
- #link("/docs/screen-capture/install")[Screen Capture]
- #link("/docs/launcher/install")[Launcher]
- #link("/docs/settings/install")[Settings]
