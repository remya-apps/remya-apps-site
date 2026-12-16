#import "/components.typ": *

#title[Remy'a Settings]

Remy'a Settings は、Hyprland デスクトップ向けの Material Design 3 Expressive 設定アプリです。ディスプレイ、サウンド、電源、デバイス、ネットワーク、外観などを 1 つのウィンドウにまとめ、インストール済みのすべての Remy'a アプリの設定を開く統一された入口も提供します。

#warning[
  Settings は *初期開発プレビュー*（`Dev`）です。このリリースのページは実装されています。このハードウェア、サービス、または権限では使えないコントロールは無効のままです。
]

= できること

- 13 のカテゴリにわたるシステム設定の変更: ディスプレイとナイトライト、サウンドデバイスとアプリ別音量、バッテリーと省電力、Bluetooth と入力デバイス、Wi-Fi と VPN、壁紙、テーマとフォント、既定のアプリ、時刻と言語、システム更新。
- Accounts では、1 つのアプリケーションを実行するキオスクセッションを設定できます。Privacy & security では、USB セキュリティキーのパスキーを管理し、インデックスするフォルダーを選べます。
- Colors and themes では、Remy'a アプリが使う表示・等幅・絵文字フォントと、構文強調表示に使うライトとダークのコードテーマを選べます。Language and Region では、時刻形式、短い日付、週の開始曜日を選べます。
- 1 つの検索ボックスからすべての設定を検索。
- 他の Remy'a アプリでも使われる共有 Material テーマとプロフィール画像の選択。
- インストール済みの各 Remy'a アプリの専用設定ウィンドウを 1 つの一覧から起動。

Settings は軽量なウィンドウであり、閉じてもバックグラウンドで動作しているものが止まることはありません。変更内容はすべての Remy'a アプリと一緒にインストールされる共有バックグラウンドサービス #link("/docs/core")[Remy'a Core] によって保持されます。

= 詳細情報

- #link("/docs/settings/install")[インストールと更新]
- #link("/docs/settings/using-settings")[Settings の使い方] — 全カテゴリと現在利用可能な項目
- #link("/docs/settings/changelog")[変更履歴]
- #link("/docs/settings/whats-next")[今後の予定]
- #link("/docs/settings/development")[開発] — リポジトリ構成と、実行するチェック
