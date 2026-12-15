#import "/components.typ": *

#title[内部構造]

= 技術スタック

Flutter 3.50.2、Rust 2024、PipeWire、GStreamer。UI コンポーネントは共有の `remya_ui` パッケージから提供されます。

= Core との関係

Settings は使い捨て可能な Flutter プロセスです。#link("/docs/core")[Remy'a Core]（`remyad`）がシステムの調停、検証、権限昇格、永続化をすべて所有するため、Settings を閉じてもバックグラウンドサービスを中断せずに GUI メモリを解放できます。

- *Core 主導のカタログ*: Settings はページ定義の静的コピーを同梱せず、`top.remya.Core1` セッション D-Bus インターフェース経由で `Get("catalog")`、`Get("page:<id>")`、`Search` を読み取ります。
- *競合のハンドリング*: 管理対象機能の保存済み設定がライブのシステム読み戻しと一致しない場合、Settings は両方の値を表示します。*Adopt system* と *Apply saved* によりどちらの方向にも解決できます。
- *システム更新*: System updates ページは Core の特権ヘルパー `remya-core-update` を使用します。

= Remy'a アプリディレクトリ

このディレクトリには、以下の配下に JSON ファイルとして登録されたアプリが表示されます:

- `$XDG_DATA_HOME/remya/apps/*.json`
- `<XDG_DATA_DIRS>/remya/apps/*.json` — 例としてシステムパッケージ向けの `/usr/share/remya/apps/*.json`。

アプリを選択すると `OpenApp` が呼び出され、そのアプリの `--settings` ウィンドウが起動します。Bar、Launcher、Screen Capture はそれぞれのアプリ環境設定を自身で所有します。

= システム連携

実装済みのページは以下のシステムコンポーネントを駆動します:

#table(
  columns: 2,
  table.header([領域], [バックエンド]),
  [ナイトライト], [`hyprsunset`],
  [アイドルポリシー], [`hypridle`],
  [壁紙], [`hyprpaper`],
  [ネットワーク], [NetworkManager],
  [カメラプレビュー], [PipeWire、GStreamer 1.28+],
  [ボリューム暗号化状態], [UDisks2（読み取り専用）],
  [プリンター], [CUPS],
  [既定のアプリ、自動起動], [MIME 関連付け、XDG 自動起動エントリ],
  [パスキー], [libfido2（USB FIDO2）。キーには資格情報管理、PIN、hidraw デバイスへのデスクトップアクセスが必要です。],
  [キオスクプレビュー], [一時的なユーザーセッション内の `cage`。],
  [ファイルのインデックス], [LocalSearch（Tracker 3 の miner 設定）。],
  [共有フォントと形式], [`remya/shared/typography.toml` と `formats.toml`。],
)

= ウィンドウ

デスクトップエントリは `top.remya.settings`（`gtk-launch top.remya.settings`）です。Settings は 1280 × 720 論理ピクセル（最小 360 × 600）のウィンドウを要求しますが、Hyprland のタイリングルールに従います。
