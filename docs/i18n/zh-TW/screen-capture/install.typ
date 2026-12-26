#import "/components.typ": *

#title[安裝與更新]

#app-meta("screen-capture")

Screen Capture 需要 #link("/docs/core")[Remy'a Core] `v0.6.0`。請先安裝或更新 Core，再安裝 Screen Capture。NixOS 模組已內含 Core。

= 安裝

#tabs(
  tab("Arch Linux (AUR)", [
    安裝 Core 與 Screen Capture 的預先編譯二進位套件：
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
    或從原始碼編譯安裝：
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
    安裝所需的系統套件（第二行僅在使用螢幕錄影與影片編輯器時需要）：
    #raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    將 Screen Capture 發行版加入系統 `flake.nix` 的 inputs，並將其模組加入 `modules` 清單。此模組已內含對應的 Core，因此您不需要另外加入 Core：
    #nix-install("screen-capture")
    接著使用您自己的主機名稱重新建置：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    截圖、錄影與影片剪輯所需的工具已隨套件提供。
  ]),
  tab("其他 Linux（發布封存檔）", [
    請先安裝 Core，再從 #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[GitHub Releases] 下載 `remya_screen_capture-0.7.1-linux-x86_64.tar.zst` 與 `SHA256SUMS`，並執行：
    #archive-install("screen-capture")
    請確認您的發行版已安裝 `grim`、`wl-clipboard`、`gtk-layer-shell`、`wayland`、`inter-font` 與 `fontconfig`；若要使用螢幕錄影與影片剪輯功能，還需安裝 `gpu-screen-recorder`、`ffmpeg`、`mpv` 與 `libepoxy`。
  ]),
)

= 設定鍵盤快捷鍵

將以下幾行加入您的 Hyprland 設定檔（`~/.config/hypr/hyprland.lua`），即可透過按鍵開啟 Screen Capture：

```lua
-- Screenshot
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("remya_screen_capture"))

-- Screen recording (press again to stop)
hl.bind("SUPER + R", hl.dsp.exec_cmd("remya_screen_capture record"))

-- Color picker
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("remya_screen_capture color"))

-- Current screen, text and QR
hl.bind("Print", hl.dsp.exec_cmd("remya_screen_capture screen"))
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("remya_screen_capture text"))
hl.bind("SUPER + SHIFT + Q", hl.dsp.exec_cmd("remya_screen_capture qr"))

-- Screen ruler
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("remya_screen_capture ruler"))
```

#tip[
  如果按下快捷鍵沒有反應，可能是 Hyprland 找不到執行檔。請將指令中的 `remya_screen_capture` 改為完整路徑 `~/.local/bin/remya_screen_capture`。
]

#table(
  columns: 2,
  table.header([快捷鍵], [功能說明]),
  [#kbd("Super") + #kbd("Shift") + #kbd("S")], [進行螢幕截圖。],
  [#kbd("Super") + #kbd("R")], [選擇要錄影的區域，或停止目前的錄影。],
  [#kbd("Super") + #kbd("Shift") + #kbd("C")], [開啟取色器。],
  [#kbd("Print")], [擷取指標所在的螢幕。],
  [#kbd("Super") + #kbd("Shift") + #kbd("T")], [從區域或視窗複製文字。],
  [#kbd("Super") + #kbd("Shift") + #kbd("Q")], [掃描區域或視窗中的 QR 碼。],
  [#kbd("Super") + #kbd("Shift") + #kbd("M")], [以螢幕尺規測量。],
)

應用程式內部的快捷鍵請參閱 #link("/docs/screen-capture/screenshots")[截圖]、#link("/docs/screen-capture/recording")[錄影]、#link("/docs/screen-capture/color-picker")[取色器] 與 #link("/docs/screen-capture/ruler")[螢幕尺規] 頁面。

= 更新

升級前請先完成任何錄影並關閉 Screen Capture。若快速啟動正在執行，請以 `systemctl --user stop top.remya.screen_capture.gui.service` 停止它。安裝程式會在作用中的圖形工作階段再次啟動該服務。請先安裝或更新 Core `v0.6.0`。

使用您的 AUR 輔助工具進行更新（例如 `paru -Syu`），或使用新版發布封存檔重複上述安裝步驟。

在 NixOS 上，請修改 `flake.nix` 中發行版 URL 的版本並重新建置。若您同時使用多款 Remy'a 應用程式，請一併更新，讓它們共用同一個 Core。
