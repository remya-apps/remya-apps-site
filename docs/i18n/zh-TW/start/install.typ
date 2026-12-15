#import "/components.typ": *

#title[安裝]

所有應用程式皆可於 Arch Linux 透過 Arch User Repository（AUR）安裝、在 NixOS 透過 flake 安裝，或在其他 Linux 發行版上透過發布封存檔安裝。每個應用程式都會連帶需要 Core——請優先安裝或更新 Core，以確保各應用程式維持相容性。

= 目前版本

#release-table()

= 安裝指令

#tabs(
  tab("Arch Linux (AUR)", [
    安裝 Core、Bar、Screen Capture 與 Launcher 的預先編譯二進位套件：
    #raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin remya-launcher-bin", block: true, lang: "fish")
    或從原始碼編譯相同的 Beta 版本：
    #raw("paru -S remya-core remya-bar remya-screen-capture remya-launcher", block: true, lang: "fish")
    若想一併體驗最新的 Settings 開發預覽版：
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
    若您安裝了 Launcher，請執行以下指令啟用其背景應用程式索引與剪貼簿歷史記錄服務：
    #raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    每個發行版都附帶適用於 `x86_64` 的 NixOS 模組。將您想使用的應用程式加入系統的 `flake.nix`。每個模組都已內含對應的 Core：
    #nix-install("bar", "screen-capture", "launcher")
    接著使用您自己的主機名稱重新建置：
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    背景服務會在下一次圖形工作階段啟動。若要更新，請一併修改每一個 Remy'a URL 中的版本，讓各應用程式繼續共用同一個 Core，然後重新建置。Settings 是開發預覽版，請依循 #link("/docs/settings/install")[它自己的 NixOS 步驟]。
  ]),
  tab("其他 Linux（發布封存檔）", [
    請從上方表格的連結依序下載 `.tar.zst` 封存檔與對應的 `SHA256SUMS` 檔案（請先處理 Core，再處理各應用程式）。驗證並安裝每一個封存檔：
    #archive-install("core")
    系統需具備 `tar`、`zstd` 與 `python`。若您以此方式安裝 Core 且希望一併安裝系統更新輔助程式，請在同一目錄下再執行 `sudo python tool/install_system_updater.py`。
  ]),
)

#tip[
  AUR 上的 Core 套件（`remya-core` 與 `remya-core-bin`）已內含系統更新輔助程式。部分應用程式需要額外套件，例如 `gpu-screen-recorder`、`ffmpeg`、`mpv` 或 `ripgrep`——各應用程式的安裝頁面均列有詳細清單。
]

= 背景服務

套件中有幾個元件會在登入後持續於背景執行，讓應用程式能快速開啟並保持狀態同步：

- *Core* — 常駐執行；在所有應用程式之間共用您的主題、帳號與設定。
- *Bar* — 狀態列本身即以背景服務形式執行。
- *Launcher* — 選用的輔助服務會讓應用程式清單與剪貼簿歷史記錄隨時待命（透過上方 *Arch Linux (AUR)* 分頁的指令啟用，或在 NixOS 上自動啟用），另可選用常駐 GUI 服務以進一步加快啟動速度。
- *Screen Capture* — 選用的常駐模式（`--background`）可讓程式在背景隨時待命。

這些服務會隨您的圖形工作階段一同啟動，因此您的系統需要具備標準的 `systemd` 使用者工作階段（Arch Linux 與 NixOS 預設即啟用）。

= 設定鍵盤快捷鍵

Bar、Screen Capture、Launcher 與 Settings 的 Hyprland 快捷鍵設定步驟都位於各自安裝指南的最後一節：

- #link("/docs/bar/install")[Bar 安裝與快捷鍵]
- #link("/docs/screen-capture/install")[Screen Capture 安裝與快捷鍵]
- #link("/docs/launcher/install")[Launcher 安裝與快捷鍵]
- #link("/docs/settings/install")[Settings 安裝與快捷鍵]

= 各應用程式安裝頁面

- #link("/docs/core/install")[Core]
- #link("/docs/bar/install")[Bar]
- #link("/docs/screen-capture/install")[Screen Capture]
- #link("/docs/launcher/install")[Launcher]
- #link("/docs/settings/install")[Settings]
