#import "/components.typ": *

#title[インストールと更新]

#app-meta("core")

= インストール

#tabs(
  tab("Arch Linux (AUR)", [
    ビルド済みバイナリパッケージをインストールします:
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
    またはソースからビルドします:
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("その他の Linux（リリースアーカイブ）", [
    #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[GitHub Releases] から `remya_core-0.4.0-linux-x86_64.tar.zst` と `SHA256SUMS` をダウンロードします。ダウンロードを検証して展開し、インストーラーを実行します:
    #archive-install("core")
    オプションのシステムアップデーターもインストールする場合:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core はセッションと一緒に自動起動します。他に設定することはありません。

= 更新

AUR からインストールした場合は、通常どおり AUR ヘルパーで更新してください。他のどの Remy'a アプリよりも先に Core を更新してください。

#note[
  *以前のオールインワン Settings パッケージからの移行ですか？* 既存の設定は自動的に引き継がれません。#link("https://github.com/remya-apps/remya-core/blob/v0.4.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration] の手順に従って手動でファイルを移動してください。
]
