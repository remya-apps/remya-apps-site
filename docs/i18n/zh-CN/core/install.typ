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
  tab("其他 Linux（发布归档包）", [
    从 #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[GitHub Releases] 下载 `remya_core-0.4.0-linux-x86_64.tar.zst` 和 `SHA256SUMS`。校验下载文件、解压并运行安装脚本：
    #archive-install("core")
    如需同时安装可选的系统更新器：
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core 会随桌面会话自动启动，无需其他额外配置。

= 更新

如果您通过 AUR 安装，只需按常规方式使用 AUR 助手更新即可。请始终先更新 Core，再更新其他 Remy'a 应用。

#note[
  *从早期一体化的 Settings 包迁移而来？* 已有配置不会自动迁移，请按照 #link("https://github.com/remya-apps/remya-core/blob/v0.4.0/docs/xdg-layout.md#moving-existing-configuration")[迁移现有配置] 中的说明手动移动文件。
]
