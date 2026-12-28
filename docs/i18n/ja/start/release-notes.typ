#import "/components.typ": *

#title[リリースノート]

スイート全体のリリース履歴です（新しい順）。各アプリにも独自の変更履歴があります: #link("/docs/core/changelog")[Core]、#link("/docs/bar/changelog")[Bar]、#link("/docs/screen-capture/changelog")[Screen Capture]、#link("/docs/launcher/changelog")[Launcher]、#link("/docs/settings/changelog")[Settings]。

= 2026-12-28

== Remy'a Screen Capture v0.8.0 #badge("beta", "Beta")

- インターフェースは共有の Remy'a の言語に従います。キャプチャ、録画、カラーピッカーは v0.7.1 と同じように動作します。
- Core `v0.7.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

== Remy'a Launcher v0.5.0 #badge("beta", "Beta")

- Launcher、クリップボード履歴、文字を開くデスクトップショートカットと、Launcher 内で使うショートカットをカスタマイズできます。
- インターフェースは共有の Remy'a の言語に従います。
- Core `v0.7.0` が必要です。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[リリースノート]、#link("/docs/launcher")[Launcher ドキュメント]

== Remy'a Bar v0.7.0 #badge("beta", "Beta")

- ピルを長押しすると、バーとクイック設定をまとめて編集できます。ピルとグループをドラッグし、中央に置くグループを選び、それらの編集を元に戻したりやり直したりできます。
- インターフェースは共有の Remy'a の言語に従います。予定範囲より後に期限が来るタスクは *Later* セクションに残ります。
- Core `v0.7.0` が必要です。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[リリースノート]、#link("/docs/bar")[Bar ドキュメント]

== Remy'a Core v0.7.0 #badge("beta", "Beta")

- Remy'a アプリは 1 つのインターフェース言語を共有します。別の言語を選ぶまで、システムの言語に従います。
- ショートカットは、キーを離したときに実行できます。左または右の Super 単体も含みます。
- カメラによる自動輝度は、1 分から 120 分ごとに測定できます。覆われたカメラはそれらの測定を一時停止し、暗い部屋ではすぐに暗くなります。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[リリースノート]、#link("/docs/core")[Core ドキュメント]

= 2026-12-26

== Remy'a Screen Capture v0.7.1 #badge("beta", "Beta")

- 複数ディスプレイでのキャプチャオーバーレイが大幅に速く開きます。
- 高速起動はアイドル中のディスプレイ配置の変化を無視するため、次のキャプチャも開始できます。
- Core `v0.6.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

= 2026-12-22

== Remy'a Screen Capture v0.7.0 #badge("beta", "Beta")

- スクロールキャプチャは手動でスクロールできます。自動スクロールはポインターを撮影範囲の外に保ち、ポインターを使っているあいだは一時停止します。
- 領域オーバーレイはより速く開き、高速起動はアイドル時のメモリ使用量が減ります。
- Core `v0.6.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

== Remy'a Launcher v0.4.0 #badge("beta", "Beta")

- グループ化した日付と自然言語の日付、不足または古いときの為替レート更新、スコープ切り替え時に残る検索クエリ、日常の名前と LaTeX 名で見つかる記号。
- Core `v0.6.0` が必要です。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[リリースノート]、#link("/docs/launcher")[Launcher ドキュメント]

== Remy'a Bar v0.6.0 #badge("beta", "Beta")

- クリップボードの画像をシェルフへ貼り付け、ステージしたテキストを編集し、ファイルの場所を開けます。クイック設定の輝度スライダーで自動輝度をオンまたはオフにできます。
- 天候に合わせた配色は天候グリフに従います。曇りと霧はアプリのテーマを維持します。
- Core `v0.6.0` が必要です。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[リリースノート]、#link("/docs/bar")[Bar ドキュメント]

== Remy'a Core v0.6.0 #badge("beta", "Beta")

- 自動輝度は、対応している各ディスプレイで周囲の明るさに追従できます。オンにするまでオフです。
- テーマと外観の更新がブロックされたままになりにくくなりました。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[リリースノート]、#link("/docs/core")[Core ドキュメント]

= 2026-12-16

== Remy'a Screen Capture v0.6.0 #badge("beta", "Beta")

- 画面ルーラーで距離と面積を測れます。録画前にマイクを選び、パターンからスクリーンショットのファイル名を付け、スポットライトと角丸の矩形で注釈を付けられます。
- 無効な設定は、キャプチャ開始前に報告されます。
- Core `v0.5.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

== Remy'a Launcher v0.3.0 #badge("beta", "Beta")

- 日付の計算、ピン留めできる計算の種類、ピン留めが残る電卓の履歴。ファイル結果は、SVG とラスター画像の共有アイコンとプレビューを使います。
- Core `v0.5.0` が必要です。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[リリースノート]、#link("/docs/launcher")[Launcher ドキュメント]

== Remy'a Bar v0.5.0 #badge("beta", "Beta")

- ワークスペースピルからウィンドウをプレビューし、別のワークスペースへドラッグできます。シェルフはファイルのプレビューを表示し、時間ごとの予報は気温とともに降水量をグラフにします。
- クイック設定のタイルは、Screen Capture 0.6.0 がインストールされているときに画面ルーラーを開きます。Bar の設定にすでに `[actions]` テーブルがある場合は、`ruler = ""` を追加してください。
- Core `v0.5.0` が必要です。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[リリースノート]、#link("/docs/bar")[Bar ドキュメント]

== Remy'a Core v0.5.0 #badge("beta", "Beta")

- 管理対象のスナップショットは、検証できたシステムの変更に追従し、その変更をデスクトップへ書き戻しません。保留中の確認と失敗した書き込みはそのまま残ります。
- 共有のコードテーマ、Material のファイルアイコン、画像プレビュー。変更されたアプリ登録は次のリクエストで適用されます。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[リリースノート]、#link("/docs/core")[Core ドキュメント]

= 2026-12-14

== Remy'a Settings v0.1.0-dev.20261214.0 #badge("dev", "Dev")

- ライトとダークの共有コードテーマ、および保存済み設定がシステムと食い違うときの、より簡潔な通知。
- Core `v0.5.0` が必要です。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[リリースノート]、#link("/docs/settings")[Settings ドキュメント]

= 2026-12-05

== Remy'a Bar v0.4.1 #badge("beta", "Beta")

- Screen Capture v0.5.0 に合わせて、クイック設定の画面録画タイルとカラーピッカータイルを修正しました。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[リリースノート]、#link("/docs/bar")[Bar ドキュメント]

== Remy'a Screen Capture v0.5.0 #badge("beta", "Beta")

- テキストと QR のキャプチャモード、ポインター下の画面を直接撮るスクリーンショット、注釈エディター内の色サンプリング。
- *破壊的変更:* `--record` と `--color-picker` は、サブコマンド `record` と `color` になりました。スクリプトと Hyprland のキーバインドを更新してください。`--settings` と `--background` はそのままです。
- Core `v0.4.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

== Remy'a Launcher v0.2.0 #badge("beta", "Beta")

- アプリ、ファイル、ブックマーク、ブラウザー履歴が 1 つの順位付けを共有します。結果を右クリックすると、そのアクションが開きます。記号は絵文字と同じ検索を使います。
- Core `v0.4.0` が必要です。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[リリースノート]、#link("/docs/launcher")[Launcher ドキュメント]

== Remy'a Bar v0.4.0 #badge("beta", "Beta")

- タイマー、アラーム、ストップウォッチに加え、ファイル、テキスト、新しいダウンロード用のシェルフ。
- 起動中のバー向けコマンド（`timer`、`stopwatch`、`shelf`）、共有の時刻・日付形式、ピン留めできる AI プロバイダー数の上限の撤廃。
- Core `v0.4.0` が必要です。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[リリースノート]、#link("/docs/bar")[Bar ドキュメント]

== Remy'a Settings v0.1.0-dev.20261204.0 #badge("dev", "Dev")

- パスキーとキオスクのページ、共有のフォントと時刻の環境設定、検索内およびページ間のキーボード操作。
- サウンドデバイスのプロファイルとポート、AppImage のバージョン規則、より分かりやすいディスプレイのセクション。
- Core `v0.4.0` が必要です。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[リリースノート]、#link("/docs/settings")[Settings ドキュメント]

== Remy'a Core v0.4.0 #badge("beta", "Beta")

- 共有のフォントと時刻形式、順位付けされた設定検索、USB セキュリティキーのパスキー、単一アプリケーションのキオスクセッション。
- 再読み込み後、バックグラウンドサービスのメモリ使用量が減ります。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[リリースノート]、#link("/docs/core")[Core ドキュメント]

= 2026-11-28

== Remy'a Screen Capture v0.4.2 #badge("beta", "Beta")

- ディスプレイレイアウトの変更、または選択を閉じると、キャプチャロックが解放され、次のスクリーンショットを開始できます。
- Core `v0.3.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

= 2026-11-27

== Remy'a Launcher v0.1.1 #badge("beta", "Beta")

- 常駐モードでは、Launcher を再度開いた直後の最初のキーが失われなくなりました。
- Core `v0.3.0` が必要です。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[リリースノート]、#link("/docs/launcher")[Launcher ドキュメント]

== Remy'a Screen Capture v0.4.1 #badge("beta", "Beta")

- 常駐モードでは、スクリーンショットのショートカットが、直前の選択とそのアクションボタンを表示することがありました。
- Core `v0.3.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

== Remy'a Screen Capture v0.4.0 #badge("beta", "Beta")

- オプションの常駐起動（`--background`）と新しい *Startup* 設定ページを追加しました。
- マルチ出力プレビューの鮮明化、専用のカラーピッカーモード、ディスプレイ内に制限された領域ドラッグとルーペ横のポインターヒント、選択後のクイックアクション（*Copy* / *Edit* / *Scan QR*）、ドッキング可能な録画ツールバーハンドルを追加しました。
- Core `v0.3.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

== Remy'a Launcher v0.1.0 #badge("beta", "Beta")

- Dev から Beta に昇格し、ビルド済みおよびソースの AUR パッケージ（`remya-launcher-bin`、`remya-launcher`）を提供開始しました。
- 設定可能な常駐起動（`top.remya.launcher.gui.service`）、直接起動できる Characters モード（`--characters`）、化学のモル質量および濃度計算、永続化されるウェブ履歴ファビコン、統一された MD3E 設定コントロールを追加しました。
- Core `v0.3.0` が必要です。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[リリースノート]、#link("/docs/launcher")[Launcher ドキュメント]

== Remy'a Bar v0.3.0 #badge("beta", "Beta")

- 天気ピルと予報パネル、時計カード内の読み取り専用 Google カレンダーと Google ToDo リスト、および任意の Google アカウントとアバター同期を追加しました。
- 行ベースのレイアウト設定への刷新、システムカードの更新・履歴オプション、アラート側選択と重大通知のクリアアクションを備えたグループ化通知の再設計、出力ごとの減光に対応したドラッグ可能な音量・輝度 OSD スライダー、クイック設定および画面上のキーボードから Launcher へのショートカットを追加しました。
- Core `v0.3.0` が必要です。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[リリースノート]、#link("/docs/bar")[Bar ドキュメント]

== Remy'a Settings v0.1.0-dev.20261126.0 #badge("dev", "Dev")

- `remya_ui` の統一された MD3E 選択コントロールを採用し、カメラプレビューの依存関係を Core `v0.3.0` と同期し、NixOS 開発シェルサポートを追加しました。
- Core `v0.3.0` が必要です。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[リリースノート]、#link("/docs/settings")[Settings ドキュメント]

== Remy'a Core v0.3.0 #badge("beta", "Beta")

- システムキーリングに保存される共有 Google アカウント認可、Google アバター同期、およびデーモン・D-Bus API・CLI における読み取り専用 Google カレンダーと Google ToDo リストのサポートを追加しました。
- 安全な最低輝度を備えた出力ごとのディスプレイ減光、および `remya_ui` の統一された MD3E 選択コントロールを追加しました。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[リリースノート]、#link("/docs/core")[Core ドキュメント]

= 2026-11-18

== Remy'a Bar v0.2.1 #badge("beta", "Beta")

- アプリがフルスクリーン表示中でも、音量、ミュート、輝度のインジケーターが表示されるようになりました。
- Core `v0.2.0` が必要です。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[リリースノート]、#link("/docs/bar")[Bar ドキュメント]

== Remy'a Screen Capture v0.3.0 #badge("beta", "Beta")

- キャプチャ、エディター、設定の各ウィンドウが開く前に、共有 Material テーマが適用されるようになりました。
- より滑らかな画像編集、動画エディターでのコマ送り・コマ戻しとトリミング、録画コントロールの音声切り替え、ツールバードラッグの高速化、キャプチャ処理の停止を防ぐタイムアウト制限を追加しました。
- Core `v0.2.0` が必要です。#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[リリースノート]、#link("/docs/screen-capture")[Screen Capture ドキュメント]

== Remy'a Launcher v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- 初のバージョン付き開発リリース: アプリ、ファイル検索（名前と内容、プレビューとアクション付き）、任意のブラウザーブックマーク・履歴を含むウェブ検索、ウィンドウスイッチャー、電卓、オフライン絵文字（Emoji 18）と記号、クリップボード履歴を搭載しました。
- Core `v0.2.0` が必要です。#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[リリースノート]、#link("/docs/launcher")[Launcher ドキュメント]

== Remy'a Bar v0.2.0 #badge("beta", "Beta")

- バーを画面の上端または下端に配置できるようになり（*Bar Settings → Layout*）、レイアウト変更時のアニメーションを追加しました。
- 共有 Material テーマとプロフィール画像の編集、音量・輝度インジケーターのアニメーション、ディスプレイ再接続時の復帰処理を追加しました。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[リリースノート]、#link("/docs/bar")[Bar ドキュメント]

== Remy'a Settings v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- 共有 Material テーマとプロフィール画像の編集、タッチスクリーンが制御するディスプレイの選択、ディスク暗号化状態の読み取り専用表示を追加しました。
- ライブのシステム値とアプリアイコンの更新信頼性を向上させました。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[リリースノート]、#link("/docs/settings")[Settings ドキュメント]

== Remy'a Core v0.2.0 #badge("beta", "Beta")

- すべてのアプリ向けの共有 Material テーマとプロフィール画像、タッチスクリーンとディスプレイの対応付け、読み取り専用のディスク暗号化状態、認証プロンプトのタイムアウト制限、アプリの自動再接続を追加しました。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[リリースノート]、#link("/docs/core")[Core ドキュメント]

= 2026-11-14

== Remy'a Screen Capture v0.2.0 #badge("beta", "Beta")

- 専用の設定ウィンドウを追加し、キャプチャオーバーレイを開く際に画面を静止させるようにしました。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[リリースノート]

== Remy'a Bar v0.1.0 #badge("beta", "Beta")

- Core 上に構築された初のベータ版。独自の設定ウィンドウとシステムイベントの画面上インジケーターを備えています。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[リリースノート]

== Remy'a Settings v0.1.0-dev.20261114.0 #badge("dev", "Dev")

- Core 上に再構築: Settings はいつでも閉じられる軽量なウィンドウになり、インストール済みの Remy'a アプリ一覧を表示するようになりました。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[リリースノート]

== Remy'a Core v0.1.0 #badge("beta", "Beta")

- 共有バックグラウンドサービスの初のベータ版。`remya` コマンドラインツールとシステム更新ヘルパーを備えています。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[リリースノート]

= 2026-11-13

== Remy'a Screen Capture v0.1.0 #badge("beta", "Beta")

- 初のベータ版: 領域・ウィンドウ・スクロールのスクリーンショット、注釈エディター、ライブ描画付き画面録画、動画トリマーと書き出し、カラーピッカーを搭載。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[リリースノート]

== Remy'a Settings v0.1.0-dev.20261113.0 #badge("dev", "Dev")

- プリンター管理、Hyprland のウィンドウルールとセッション変数、画面上インジケーターの配置、Launcher のクリップボード設定を追加。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[リリースノート]

= 2026-11-11

== Remy'a Bar v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- 再起動後も残る通知履歴、CodexBar の AI 使用量リングとカード、ディスプレイ変更やサスペンド後の復帰処理を追加。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[リリースノート]

== Remy'a Settings v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- AI ページの再設計、デスクトップ・外観・言語コントロールの拡充、より安全なテーマパックのインストールを追加。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[リリースノート]

= 2026-11-09

== Remy'a Bar v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- 初の開発プレビュー: 全モニター上のバー、ワークスペース、メディア、トレイ、時計、電源・リソースカード、NVIDIA GPU 統計、クイック設定を搭載。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[リリースノート]

== Remy'a Settings v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- ディスプレイ、背景、電源、入力デバイス、テーマ、マルチタスクを対象とした初の開発プレビュー。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[リリースノート]
