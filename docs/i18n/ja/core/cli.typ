#import "/components.typ": *

#title[CLI リファレンス]

`top.remya.Core1` のすべての D-Bus メソッドには、対応する `remya` サブコマンドがあります。出力は UTF-8 JSON です。

#table(
  columns: 2,
  table.header([コマンド], [用途]),
  [`remya get <key>`], [`theme`、`catalog`、`page:<id>`、`system`、`display`、`display-brightness`、`auto-brightness`、`display-gamma`、`night-light`、`hostname`、`date-time`、`network`、`proxy`、`airplane`、`bluetooth`、`sound`、`power`、`battery-saver`、`battery-history:<json>`、`cameras`、`account-information`、`google-account`、`passkeys`、`kiosk`、`formats`、`interface`、`typography`、`code-theme`、`search-index`、`storage`、`printers`、`cleanup`、`startup`、`background`、`accent`、`fonts`、`system-information`、`updates`、`about`、または `<app-id>.<key>` を読み取ります。],
  [`remya get auto-brightness`], [自動輝度の設定、有効な光源、最新の測定値、各ディスプレイを読み取ります。],
  [`remya set auto-brightness.enabled <true|false>`], [自動輝度をオンまたはオフにします。開始時はオフです。],
  [`remya set auto-brightness.source <sensor|daylight|camera>`], [光源を選びます。カメラは選択したときだけ使われます。],
  [`remya set auto-brightness.interval <1-120>`], [カメラ測定の間隔（分）。既定は 5 です。],
  [`remya set auto-brightness.output:<output> <true|false>`], [1 つのディスプレイを含めるかスキップします。],
  [`remya set auto-brightness.reset reset`], [学習した輝度を忘れ、現在のレベルからやり直します。],
  [`remya get interface`], [共有のインターフェース言語を読み取ります。既定は `system` です。],
  [`remya set interface.language <language>`], [Remy'a アプリの言語を設定します: `system`、または `en`、`zh-Hans`、`zh-Hant`、`ja`、`ko`、`de`、`fr`、`es`、`pt-BR`、`ru`、`it`、`pl`、`nl`、`tr`、`uk`、`cs`、`sv`、`id`、`vi`、`th`。システムのロケールは変えません。翻訳がない箇所は英語のままです。],
  [`remya highlight`], [共有コードテーマで標準入力のテキストをハイライトします。`--path`、`--language`、`--dark`、`--ansi` は、ファイルのヒント、構文、ダークスロット、端末の色を選びます。],
  [`remya set <id> <value|->`], [システム、共有、またはアプリの設定を検証し、アトミックに永続化して適用します（`-` で標準入力から値を読み取ります）。`google-account.connect`、`google-account.avatar-sync`、`google-account.disconnect`、`google-account.cancel` を含みます。],
  [`remya google-calendar <json|->`], [接続済みアカウントの Google カレンダーと展開された繰り返しの予定を読み取ります（`-` で標準入力から JSON を読み取ります）。],
  [`remya google-tasks <json|->`], [アカウントに紐づく Google ToDo リスト操作を実行します（`-` で標準入力から JSON を読み取ります）。],
  [`remya passkey-list <device-id>` / `remya passkey-delete <device-id> <id>`], [1 つの USB セキュリティキー上の発見可能なパスキーを一覧表示または削除します。PIN は入力を求められ、保存されません。],
  [`remya get backup.configuration-export` / `remya theme-backup-preview <json|->` / `remya set backup.configuration-restore <json|->`], [共有 Material テーマをエクスポート、確認、復元します。],
  [`remya replace <app>.<key> <json|-> <rev>`], [アプリ環境設定に対するリビジョン確認付き書き込み（`-` で標準入力から JSON を読み取ります）。],
  [`remya manage <feature>`], [システム機能の現在のライブスナップショットを取得し、管理対象にします。],
  [`remya resolve <feature> <source>`], [`system` または `settings` で競合を解決します（保留中の `display` モード変更の場合は `keep` / `revert`）。],
  [`remya install-appimage <path>`], [AppImage をインストールし、Settings に進捗を表示します。],
  [`remya list` / `remya search <query>`], [カタログコントロールを一覧表示するか、検索します。すべての単語が一致する必要があります。完全一致の名前と ID が最初、次に前方一致、その後により広い一致です。],
  [`remya open [page]` / `remya open-app <id> [page]`], [Settings を開くか、`--settings [page]` 付きでアプリの `[Desktop Action settings]` を起動します。],
  [`remya watch [theme|all]`], [`Changed` シグナルを JSON 行としてストリーミングします。],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [ライブ観測の更新、システムの再起動、Settings GUI を閉じる、または `remyad` の終了を行います。],
)

`manage` と `resolve` の意味については #link("/docs/core/settings-model")[設定モデル] を参照してください。
