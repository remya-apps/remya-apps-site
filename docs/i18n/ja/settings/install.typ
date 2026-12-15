#import "/components.typ": *

#title[インストールと更新]

#app-meta("settings")

Settings には #link("/docs/core")[Remy'a Core `v0.5.0`] が必要です。先に Core をインストールまたは更新してください。NixOS モジュールには Core が含まれています。

= インストール

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    システムの `flake.nix` の inputs に Settings のリリースを追加し、そのモジュールを `modules` の一覧に追加します。モジュールには対応する Core がすでに含まれているため、Core を自分で追加する必要はありません:
    #nix-install("settings")
    その後、自分のホスト名を使って再ビルドします:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    NixOS ではシステムの更新とシステム全体の変更を設定で管理するため、管理者権限が必要な Settings のコントロールは利用できません。
  ]),
  tab("その他の Linux（リリースアーカイブ）", [
    先に Core `v0.5.0` をインストールしてください。続いて #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[GitHub Releases] から `remya_settings-0.1.0-dev.20261214.0-linux-x86_64.tar.zst` と `SHA256SUMS` をダウンロードし、次を実行します:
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

NixOS では、`flake.nix` のリリース URL にあるバージョンを変更して再ビルドします。複数の Remy'a アプリを使う場合は、同じ Core を共有するようまとめて更新してください。
