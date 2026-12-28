#import "/components.typ": *

#title[安裝與更新]

#app-meta("launcher")

Launcher 需要 #link("/docs/core")[Remy'a Core] `v0.7.0`。請先安裝或更新 Core，再安裝 Launcher。NixOS 模組已內含 Core。

= 安裝

#tabs(
  tab("Arch Linux (AUR)", [
    安裝 Core 與 Launcher 的預先編譯二進位套件：
    #raw("paru -S remya-core-bin remya-launcher-bin", block: true, lang: "fish")
    或從原始碼編譯安裝：
    #raw("paru -S remya-core remya-launcher", block: true, lang: "fish")
    安裝所需的系統套件與選用輔助工具（`ripgrep` 用於搜尋檔案內容；`wl-clipboard` 用於啟用 *複製檔案* 動作）：
    #raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    將 Launcher 發行版加入系統 `flake.nix` 的 inputs，並將其模組加入 `modules` 清單。此模組已內含對應的 Core，因此您不需要另外加入 Core：
    #nix-install("launcher")
    接著使用您自己的主機名稱重新建置：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    `ripgrep`、`wl-clipboard` 與其他輔助工具已隨套件提供。
  ]),
  tab("其他 Linux（發布封存檔）", [
    請先安裝 Core `v0.7.0`，再從 #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub Releases] 下載 `remya_launcher-0.5.0-linux-x86_64.tar.zst` 與 `SHA256SUMS`，並執行：
    #archive-install("launcher")
    請確認系統已安裝 `gtk-layer-shell` 與 `inter-font`；若需使用檔案內容搜尋與 *複製檔案* 功能，請一併安裝 `ripgrep` 與 `wl-clipboard`。
  ]),
)

= 啟用背景輔助服務

Launcher 透過背景使用者服務來維持已安裝應用程式清單的最新狀態、記錄剪貼簿歷史，並在 #link("/docs/launcher/settings")[設定] 中啟用 *快速啟動* 時預先在背景載入視窗。安裝程式與 NixOS 模組會自動啟用這些服務。在其他安裝方式下，您可以手動執行以下指令啟用：

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= 設定鍵盤快捷鍵

以 `remya_launcher --settings shortcuts` 開啟 *快捷鍵*，並在那裡錄製桌面快捷鍵。單獨輕點 Super 會儲存為放開快捷鍵。您也可以在 Hyprland（`~/.config/hypr/hyprland.lua`）中手動加入相同的綁定。單擊 #kbd("Super") 鍵即可開啟或關閉 Launcher，按下 #kbd("Super") + #kbd("V") 則可開啟剪貼簿歷史記錄：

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
  在 NixOS 與 AUR 套件中，Launcher 已位於您的 `PATH`。請將第一行改為 `local launcher = "remya_launcher"`。
]

Launcher 內部的操作快捷鍵請參閱 #link("/docs/launcher/search")[搜尋與啟動] 頁面。這些組合鍵是預設值，您可以在同一個快捷鍵頁面變更它們。

= 更新

使用您的 AUR 輔助工具更新（例如 `paru -Syu`），或使用新版發布封存檔重複上述步驟。每次更新請務必先更新 Core，再更新 Launcher。

在 NixOS 上，請修改 `flake.nix` 中發行版 URL 的版本並重新建置。若您同時使用多款 Remy'a 應用程式，請一併更新，讓它們共用同一個 Core。
