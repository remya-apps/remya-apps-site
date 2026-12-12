#import "/components.typ": *

#title[インストールと更新]

#app-meta("settings")

Settings には #link("/docs/core")[Remy'a Core `v0.4.0`] が必要です。先に Core をインストールまたは更新してください。

= インストール

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("その他の Linux（リリースアーカイブ）", [
    先に Core `v0.4.0` をインストールしてください。続いて #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[GitHub Releases] から `remya_settings-0.1.0-dev.20261204.0-linux-x86_64.tar.zst` と `SHA256SUMS` をダウンロードし、次を実行します:
    #archive-install("settings")
  ]),
)

#note[
  *Bluetooth & devices* 配下のカメラプレビューには、`pipewire` および `gstreamer` 1.28 以降とそのベースプラグインが必要です。
]

= Settings を開く

アプリケーションメニューから *Remy'a Settings* を起動するか、次を実行します:

#raw("remya_settings", block: true, lang: "fish")

`gtk-launch top.remya.settings` も使用できます。

= キーボードバインドの設定

必要に応じて `~/.config/hypr/hyprland.lua` にショートカットを追加し、どこからでも Settings を開けるようにします:

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= 更新

AUR からインストールした場合は、通常どおり AUR ヘルパーで更新してください。必ず Settings より先に Core を更新してください。
