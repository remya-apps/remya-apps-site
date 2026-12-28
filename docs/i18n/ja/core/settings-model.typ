#import "/components.typ": *

#title[設定モデル]

= 階層

Core は 1 つのアプリをインストールしただけで無関係なデスクトップ設定が静かに書き換わることがないよう、設定を 3 つの階層に分けています:

#table(
  columns: 3,
  table.header([階層], [所有者], [永続化パス]),
  [System], [機能クレート（`display`、`input`、`network`、`power`、`sound`、...）], [`$XDG_CONFIG_HOME/remya/system/`],
  [Shared], [Material テーマ（`theme.toml`）、時刻と日付の形式（`formats.toml`）、インターフェース言語（`interface.toml`）、フォント一覧（`typography.toml`）、コードテーマ（`code-theme.toml`）、壁紙アクセント（`accent.toml`）、AI エンドポイント（`ai.toml`）、任意の Google OAuth クライアント（`google-oauth-client.json`）], [`$XDG_CONFIG_HOME/remya/shared/`],
  [App], [`remya/apps/<id>.json` 内の個別アプリ登録], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

= オンデマンド管理

システム機能は、保存済みスナップショットファイルが存在する場合にのみ *管理対象（managed）* になります（`remya manage <feature>` の実行後、Settings でそのページを開いた後、または `set` もしくは `resolve` が成功した後）。それまでは、`remyad` はライブ状態の監視のみを行い、起動時に Hyprland やシステムファイルを書き込むことはありません。

管理対象の設定が Remy'a の外で変わり、Core が新しい値を検証できる場合、更新時に保存済みスナップショットを更新します。その更新はシステムへ書き戻しません。保留中の確認と失敗した書き込みはそのまま残ります。保存済みの値とライブのデスクトップがなお食い違う場合、Core は競合を報告し、明示的な判断を待ちます: `resolve <feature> system`（ライブのシステム値を採用）または `resolve <feature> settings`（保存済みの値を適用）。

自然に変化する値は常にライブ状態に追従します: 音量、ミュート、既定のオーディオデバイス、Wi-Fi 無線、VPN/ホットスポット状態、CUPS キュー、自動起動エントリ。

= 自動輝度

自動輝度はシステム設定ですが、Manage と Resolve は使いません。開始時はオフで、最初の成功した Set まで何も書き込みません。その Set が `auto-brightness.toml` を作成します。学習した曲線はそのファイルにあります。Settings で Display を開いても、オンにはなりません。

= アプリ所有の環境設定

アプリは `$XDG_DATA_HOME/remya/apps/<id>.json` に厳格な Draft 2020-12 JSON Schema を登録します。変更された登録は次のリクエストで読み込まれるため、アップグレードで Core の再起動は不要です。Core は次の処理を行います:

- 書き込みをアトミックに検証し、JSON の `null` 値を拒否する。
- 各値に対して SHA-256 リビジョンを計算する。
- `Replace(id, json, revision)` をサポートし、同時編集時に別ウィンドウの変更を黙って上書きせず競合を検出できるようにする。
