#import "/components.typ": *

#title[インストール]

すべてのアプリは、Arch Linux では Arch User Repository（AUR）から、NixOS では flake から、その他の Linux ディストリビューションではリリースアーカイブからインストールできます。各アプリと一緒に Core が導入されます — アプリの互換性を保つため、必ず Core を先にインストールまたは更新してください。

= 現在のバージョン

#release-table()

= インストールコマンド

#tabs(
  tab("Arch Linux (AUR)", [
    Core、Bar、Screen Capture、Launcher をビルド済みバイナリパッケージとしてインストールします:
    #raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin remya-launcher-bin", block: true, lang: "fish")
    同じベータリリースをソースからビルドする場合はこちらを使用します:
    #raw("paru -S remya-core remya-bar remya-screen-capture remya-launcher", block: true, lang: "fish")
    最新の Settings 開発プレビューを Core と一緒に試す場合:
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
    Launcher をインストールした場合は、次のコマンドでバックグラウンドのアプリインデックスとクリップボード履歴を有効にします:
    #raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    各リリースには `x86_64` 向けの NixOS モジュールが含まれています。使いたいアプリをシステムの `flake.nix` に追加します。各モジュールには対応する Core がすでに含まれています:
    #nix-install("bar", "screen-capture", "launcher")
    その後、自分のホスト名を使って再ビルドします:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    バックグラウンドサービスは次のグラフィカルセッションとともに起動します。更新するときは、アプリが同じ Core を共有し続けるよう、すべての Remy'a URL のバージョンをまとめて変更してから再ビルドします。Settings は開発プレビューであり、#link("/docs/settings/install")[独自の NixOS 手順] があります。
  ]),
  tab("その他の Linux（リリースアーカイブ）", [
    上の表のリンクから、最初に Core の `.tar.zst` アーカイブと `SHA256SUMS` ファイルをダウンロードし、続けて各アプリをダウンロードします。それぞれ検証してインストールします:
    #archive-install("core")
    `tar`、`zstd`、`python` が必要です。この方法で Core をインストールし、システム更新ヘルパーも利用したい場合は、同じフォルダーから `sudo python tool/install_system_updater.py` も実行してください。
  ]),
)

#tip[
  AUR の Core パッケージ（`remya-core` および `remya-core-bin`）には、すでにシステム更新ヘルパーが含まれています。アプリによっては `gpu-screen-recorder`、`ffmpeg`、`mpv`、`ripgrep` などの追加パッケージが必要です — 各アプリのインストールページに一覧があります。
]

= バックグラウンドサービス

アプリが素早く起動し、同期状態を保てるよう、ログイン後もバックグラウンドで動作し続けるコンポーネントがあります:

- *Core* — 常時稼働し、テーマ、アカウント、設定をすべてのアプリと共有します。
- *Bar* — バー自体がバックグラウンドサービスとして動作します。
- *Launcher* — アプリ一覧とクリップボード履歴を準備状態に保つオプションのヘルパー（*Arch Linux (AUR)* タブのコマンドで有効化、または NixOS では自動）に加え、起動を高速化するオプションの常駐 GUI サービスがあります。
- *Screen Capture* — オプションの常駐モード（`--background`）により、アプリをバックグラウンドで待機させられます。

これらはグラフィカルセッションとともに起動するため、システムには通常の `systemd` ユーザーセッション（Arch Linux と NixOS ではデフォルト）が必要です。

= キーボードバインドの設定

Bar、Screen Capture、Launcher、Settings の Hyprland キーバインドは、各アプリのインストールガイドの最後の手順として設定します:

- #link("/docs/bar/install")[Bar のインストールとキーバインド]
- #link("/docs/screen-capture/install")[Screen Capture のインストールとキーバインド]
- #link("/docs/launcher/install")[Launcher のインストールとキーバインド]
- #link("/docs/settings/install")[Settings のインストールとキーバインド]

= アプリ別のインストールページ

- #link("/docs/core/install")[Core]
- #link("/docs/bar/install")[Bar]
- #link("/docs/screen-capture/install")[Screen Capture]
- #link("/docs/launcher/install")[Launcher]
- #link("/docs/settings/install")[Settings]
