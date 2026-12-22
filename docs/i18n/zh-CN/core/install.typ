#import "/components.typ": *

#title[安装与更新]

#app-meta("core")

= 安装

#tabs(
  tab("Arch Linux (AUR)", [
    安装预编译二进制包：
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
    或从源码构建：
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    每款 Remy'a 应用的 NixOS 模块都已包含 Core，因此只有在单独安装 Core 时才需要这一步。将发布版本添加到系统 `flake.nix` 的 inputs，并将其模块加入 `modules` 列表：
    #nix-install("core")
    然后使用您自己的主机名重新构建：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("其他 Linux（发布归档包）", [
    从 #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[GitHub Releases] 下载 `remya_core-0.6.0-linux-x86_64.tar.zst` 和 `SHA256SUMS`。校验下载文件、解压并运行安装脚本：
    #archive-install("core")
    如需同时安装可选的系统更新器：
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core 会随桌面会话自动启动，无需其他额外配置。基于传感器的 #link("/docs/core/automatic-brightness")[自动亮度] 需要 `iio-sensor-proxy`。外接显示器的亮度仍然需要 `ddcutil`。

= 更新

如果您通过 AUR 安装，只需按常规方式使用 AUR 助手更新即可。请始终先更新 Core，再更新其他 Remy'a 应用。

在 NixOS 上，修改 `flake.nix` 中发布 URL 的版本并重新构建。如果您使用多款 Remy'a 应用，请一并更新，以便它们共享同一个 Core。可选的系统更新器仅适用于 Arch Linux。

#note[
  *从早期一体化的 Settings 包迁移而来？* 已有配置不会自动迁移，请按照 #link("https://github.com/remya-apps/remya-core/blob/v0.6.0/docs/xdg-layout.md#moving-existing-configuration")[迁移现有配置] 中的说明手动移动文件。
]
