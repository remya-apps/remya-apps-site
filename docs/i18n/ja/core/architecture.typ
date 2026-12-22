#import "/components.typ": *

#title[アーキテクチャ]

Core は、Hyprland 上のすべての Remy'a アプリ向けの共有バックエンドです（Rust 2024、D-Bus、Dart CLI）。各アプリは他の GUI アプリに依存するのではなく、オブジェクトパス `/top/remya/Core1` にあるバージョン管理されたセッション D-Bus API `top.remya.Core1` と直接通信します。これにより Bar、Screen Capture、Launcher、Settings は疎結合に保たれます。

#warning[
  Core は Beta 段階です。リリース間でインターフェースや設定キーが変更される場合があります。
]

= コンポーネント

- *`remyad`*: 常駐 Rust デーモン（Flutter 非使用）。`graphical-session.target` 配下の `top.remya.core.service` によって起動されるか、D-Bus アクティベーション（`top.remya.Core1.service`）によりオンデマンドで起動します。
- *`remya`*: Dart からコンパイルされたコマンドラインインターフェースで、`top.remya.Core1` と完全な操作パリティを持ちます。#link("/docs/core/cli")[CLI リファレンス] を参照してください。
- *`remya-core-update`*: 専用の root アップデーター（`upgrade [--include-held]`）。`pkexec` 経由で固定の `pacman -Syu` のみを実行し、任意のコマンドやパッケージのインストールは公開しません。
- *クライアントパッケージ*: 純粋な Dart D-Bus クライアントである `packages/remya_client`、共有 Material テーマコントローラー、アイデンティティアセット、アカウントとアバターのコントロール、ファイルと画像のプレビュー、共有設定コントロールを提供する `packages/remya_ui`、および共有の Material ファイル・フォルダーアイコンである `packages/remya_file_icons`。
- *自動輝度*: `remyad` は、光センサー、日照の推定、または選択したカメラからハードウェア輝度を調整できます。開始時は無効です。

Core は共有 Material テーマの永続化も担います。設定の保存方法は #link("/docs/core/settings-model")[設定モデル] を、パスは #link("/docs/core/dbus-and-files")[D-Bus とファイル] を参照してください。
