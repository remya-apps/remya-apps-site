#import "/components.typ": *

#title[安裝與更新]

#app-meta("core")

= 安裝

#tabs(
  tab("Arch Linux (AUR)", [
    安裝預先編譯的二進位套件：
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
    或從原始碼編譯安裝：
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("其他 Linux（發布封存檔）", [
    從 #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[GitHub Releases] 下載 `remya_core-0.4.0-linux-x86_64.tar.zst` 與 `SHA256SUMS`。驗證下載檔案、解壓縮並執行安裝程式：
    #archive-install("core")
    若要一併安裝選用的系統更新輔助程式：
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core 會隨您的桌面工作階段自動啟動，無需進行其他設定。

= 更新

如果您是透過 AUR 安裝，請像平常一樣使用 AUR 輔助工具更新即可。更新順序請務必先更新 Core，再更新其他 Remy'a 應用程式。

#note[
  *從舊版整合式 Settings 套件升級而來嗎？* 現有的設定檔不會自動遷移。請依照 #link("https://github.com/remya-apps/remya-core/blob/v0.4.0/docs/xdg-layout.md#moving-existing-configuration")[遷移現有設定] 手動搬移檔案。
]
