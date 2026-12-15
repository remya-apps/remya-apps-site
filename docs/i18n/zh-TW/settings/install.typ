#import "/components.typ": *

#title[安裝與更新]

#app-meta("settings")

Settings 需要 #link("/docs/core")[Remy'a Core `v0.5.0`]。請先安裝或更新 Core。NixOS 模組已內含 Core。

= 安裝

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    將 Settings 發行版加入系統 `flake.nix` 的 inputs，並將其模組加入 `modules` 清單。此模組已內含對應的 Core，因此您不需要另外加入 Core：
    #nix-install("settings")
    接著使用您自己的主機名稱重新建置：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    NixOS 透過您的系統設定管理系統更新與全系統變更，因此需要系統管理員權限的 Settings 控制項無法使用。
  ]),
  tab("其他 Linux（發布封存檔）", [
    請先安裝 Core `v0.5.0`。接著從 #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[GitHub Releases] 下載 `remya_settings-0.1.0-dev.20261214.0-linux-x86_64.tar.zst` 與 `SHA256SUMS`，並執行：
    #archive-install("settings")
  ]),
)

#note[
  *藍牙與裝置* 下的攝影機預覽功能需要 `pipewire` 以及 1.28 或更新版本的 `gstreamer`（含基礎外掛程式）。
]

= 開啟 Settings

從應用程式選單啟動 *Remy'a Settings*，或執行以下指令：

#raw("remya_settings", block: true, lang: "fish")

您也可以使用 `gtk-launch top.remya.settings`。

= 設定鍵盤快捷鍵

您可在 `~/.config/hypr/hyprland.lua` 中選配快捷鍵，方便隨時開啟 Settings：

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= 更新

如果您是透過 AUR 安裝，請像平常一樣使用 AUR 輔助工具更新。更新時請務必先更新 Core，再更新 Settings。

在 NixOS 上，請修改 `flake.nix` 中發行版 URL 的版本並重新建置。若您同時使用多款 Remy'a 應用程式，請一併更新，讓它們共用同一個 Core。
