#import "/components.typ": *

#title[安裝與更新]

#app-meta("bar")

#note[
  Bar `v0.5.0` 需要 #link("/docs/core")[Remy'a Core] `v0.5.0`。請先安裝或更新 Core，再安裝 Bar。NixOS 模組已內含 Core。
]

= 安裝

#tabs(
  tab("Arch Linux (AUR)", [
    安裝 Core 與 Bar 的預先編譯二進位套件：
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
    或從原始碼編譯安裝：
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    將 Bar 發行版加入系統 `flake.nix` 的 inputs，並將其模組加入 `modules` 清單。此模組已內含對應的 Core，因此您不需要另外加入 Core：
    #nix-install("bar")
    接著使用您自己的主機名稱重新建置：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("其他 Linux（發布封存檔）", [
    請先安裝 Core，再從 #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[GitHub Releases] 下載 `remya_bar-0.5.0-linux-x86_64.tar.zst` 與 `SHA256SUMS`。驗證下載檔案、解壓縮並執行安裝程式：
    #archive-install("bar")
  ]),
)

在 Arch Linux 上，若需顯示 NVIDIA 顯示卡的 GPU 使用率，請另外安裝 `nvidia-utils`。若需使用 AI 訂閱用量圓環，請安裝 `codexbar-cli`。兩者皆為選用項目。

= 開機自動啟動

安裝完成後，Bar 會在您每次登入圖形工作階段時自動啟動。若要關閉自動啟動並立即停止 Bar：

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

若要重新啟用：

#raw("systemctl --user enable --now top.remya.bar.service", block: true, lang: "fish")

在 NixOS 上，服務屬於系統設定的一部分。若要停止 Bar 自行啟動，請將下列內容加入 `configuration.nix`（並在其參數中包含 `lib`），然後重新建置：

```nix
systemd.user.services."top.remya.bar".wantedBy = lib.mkForce [ ];
```

= 設定鍵盤快捷鍵

若要透過鍵盤控制 Bar，請將以下綁定加入您的 Hyprland 設定檔（`~/.config/hypr/hyprland.lua`），讓按鍵能開啟快速設定面板並顯示音量與亮度彈出視窗。每條綁定只是將觸發的按鍵事件通知 Bar。

#note[
  這些綁定使用 `gdbus`，NixOS 預設不會安裝它。請先在 `configuration.nix` 中加入 `environment.systemPackages = [ pkgs.glib ];`。
]

#kbd("Super") + #kbd("A") 可切換快速設定側邊欄。鍵盤上的媒體鍵與亮度鍵可調整音量和亮度並顯示 Bar 的彈出視窗；這些按鍵在螢幕鎖定時依然有效，且長按音量與亮度鍵會連續重複觸發。您也可以直接用滑鼠拖曳音量與亮度彈出視窗中的滑桿。

```lua
local barShortcutSignal = 'gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.'

-- Toggle Quick Settings sidebar
hl.bind(
    "SUPER + A",
    hl.dsp.exec_cmd(barShortcutSignal .. 'ToggleSidebar "$HYPRLAND_INSTANCE_SIGNATURE"')
)

-- Volume and brightness keybindings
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

== 流暢的面板動畫

通知面板與快速設定側邊欄本身已內建動畫效果。請加入此圖層規則，避免 Hyprland 額外疊加開啟／關閉動畫而造成擠壓或過度回彈：

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

您可以在 #link("/docs/bar/settings")[設定] 中自訂音量與亮度的每次調整幅度。

= 更新

如果您是透過 AUR 安裝，請像平常一樣使用 AUR 輔助工具更新即可。更新順序請務必先更新 Core，再更新 Bar。

在 NixOS 上，請修改 `flake.nix` 中發行版 URL 的版本並重新建置。若您同時使用多款 Remy'a 應用程式，請一併更新，讓它們共用同一個 Core。
