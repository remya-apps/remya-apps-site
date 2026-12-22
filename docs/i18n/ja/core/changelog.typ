#import "/components.typ": *

#title[変更履歴]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- 自動輝度は、対応している各ディスプレイで周囲の明るさに追従できます。オンにするまでオフです。Core は環境光センサーまたは日照の推定を使い、カメラは選択した場合にのみ使います。
- 手動で輝度を変えると、光が変わるまでその値が残ります。学習した輝度をリセットでき、ディスプレイを除外することもできます。
- 共有テーマや外観の変更が、別の更新のあとでもブロックされたままになりにくくなりました。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[リリースノート]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- 管理対象のシステム設定が Remy'a の外で変わったとき、Core は新しい値を検証できれば、更新時に保存済みスナップショットを更新します。その更新はデスクトップへ書き戻しません。保留中の確認と失敗した書き込みはそのまま残します。
- 構文強調表示用の共有コードテーマ、共有の Material ファイルアイコン、SVG とその他のラスター形式を含む画像プレビュー。
- 変更されたアプリ登録は次のリクエストで読み込まれます。Core の再起動は不要です。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[リリースノート]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- Remy'a アプリ向けの共有の時刻・日付形式とフォント一覧: 12 時間または 24 時間表示、短い日付、週の開始曜日、表示・等幅・絵文字フォント。
- 設定検索は、完全一致の名前と ID を最初に、次に前方一致、その後により広い一致を順位付けします。
- キーリピート、Num Lock、レイアウトを考慮したショートカット、サウンドデバイスのプロファイルとポート。
- USB セキュリティキー: 発見可能なパスキーの一覧表示と削除。単一アプリケーションのキオスクセッション。ネストしたプレビューと、任意のサインインセッション付き。
- 共有 Material テーマのエクスポートと復元、および Remy'a アプリ向けの共有ファイル・テキストプレビュー。
- 再読み込み後、バックグラウンドサービスのメモリ使用量が減ります。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[リリースノート]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 共有 Google アカウントサービス: Secret Service キーリング（`libsecret`）にトークンを保存する PKCE S256 + OpenID Connect デスクトップ OAuth フロー、任意のプロフィール画像同期、読み取り専用 Google カレンダーのスナップショット、および Google ToDo リストの読み書き。
- `hyprsunset` を介した出力ごとのディスプレイ減光分離、および生のバックライト値 `1` での表示が確認されたパネル向けのオプトイン環境変数 `REMYA_BACKLIGHT_RAW_ONE`。
- `remya_ui` における統一された MD3E 選択コントロール（`SettingsSegmentedButton` および `SettingChoice`）。
- NixOS 開発シェル（`shell.nix`、`nix/flutter-shell.nix`）とデバッグガイド。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[リリースノート]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 任意の Remy'a アプリから編集できる、共有 Material テーマとプロフィール画像。
- タッチスクリーンがどのディスプレイに属するかの選択。
- 各ディスクボリュームが暗号化されているかの表示（読み取り専用）。
- 信頼性の向上: 認証情報待ちのタイムアウト設定と、アプリのライブ更新への自動再接続。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[リリースノート]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Settings から分離された初のスタンドアロンベータ版: バックグラウンドサービス、`remya` コマンドラインツール、アプリ環境設定ストレージ、システム設定の慎重なハンドリング、および任意のシステムアップデーター。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[リリースノート]
