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
  tab("NixOS (flake)", [
    各 Remy'a アプリの NixOS モジュールにはすでに Core が含まれているため、これは Core だけをインストールする場合にのみ必要です。システムの `flake.nix` の inputs にリリースを追加し、そのモジュールを `modules` の一覧に追加します:
    #nix-install("core")
    その後、自分のホスト名を使って再ビルドします:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("その他の Linux（リリースアーカイブ）", [
    #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[GitHub Releases] から `remya_core-0.6.0-linux-x86_64.tar.zst` と `SHA256SUMS` をダウンロードします。ダウンロードを検証して展開し、インストーラーを実行します:
    #archive-install("core")
    オプションのシステムアップデーターもインストールする場合:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core はセッションと一緒に自動起動します。他に設定することはありません。センサーによる #link("/docs/core/automatic-brightness")[自動輝度] には `iio-sensor-proxy` が必要です。外部モニターの輝度には、引き続き `ddcutil` が必要です。

= 更新

AUR からインストールした場合は、通常どおり AUR ヘルパーで更新してください。他のどの Remy'a アプリよりも先に Core を更新してください。

NixOS では、`flake.nix` のリリース URL にあるバージョンを変更して再ビルドします。複数の Remy'a アプリを使う場合は、同じ Core を共有するようまとめて更新してください。任意のシステムアップデーターは Arch Linux 専用です。

#note[
  *以前のオールインワン Settings パッケージからの移行ですか？* 既存の設定は自動的に引き継がれません。#link("https://github.com/remya-apps/remya-core/blob/v0.6.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration] の手順に従って手動でファイルを移動してください。
]
