#import "/components.typ": *

#title[設定と内部構造]

= 環境設定

`v0.2.0` 以降、録画およびカラーピッカーの環境設定は Remy'a Core の `AppPreferences('remya-screen-capture')` 配下に保存されます。設定ウィンドウ（`--settings [page]`）では次のページが提供されます:

#table(
  columns: 2,
  table.header([ページ ID], [キー]),
  [`screenshot`], [保存ファイル名のパターン（`fileName`、既定 `Screenshot_{date}_{time}`、最大 200 文字、`/` なし）。],
  [`recording`], [システム音声、マイク、カーソルキャプチャのデフォルトトグル。入力デバイスは録画セットアップバーで選びます。],
  [`color-picker`], [取得時の動作（`copyAndOpen`、`copyOnly`、`openOnly`）、デフォルト形式、有効な形式リスト、大文字フォーマット、履歴サイズ（0–128）。],
  [`text-recognition`], [動作（`copyAndShow`、`copyOnly`、`openOnly`）、レイアウト（`auto`、`lines`、`paragraph`、`code`）、記号の復元、モデル（`tiny`、`small`、`medium`）、ダウンロード元。],
  [`startup`], [起動モード（`resident-startup` ブール値、デフォルト `true`）。`top.remya.screen_capture.gui.service` がバックグラウンドで待機し続けるかを制御します。],
  [`language`], [共有のインターフェース言語（20 言語、既定はシステムの言語）。この選択は #link("/docs/core")[Remy'a Core] を通じてすべての Remy'a アプリに適用されます。],
  [`material-theme`], [#link("/docs/core")[Remy'a Core] を通じて同期される共有 Material テーマ。],
)

= キャプチャパイプライン

- *起動時の画面静止*: すべての出力を Wayland screencopy で共有メモリへキャプチャし、一括で失敗した場合は `grim` に切り替えます。PNG の往復なしで表示するため、一時的な UI も鮮明なマルチ出力プレビューでキャプチャできます。
- *スクロールキャプチャ*: `zwlr_virtual_pointer_v1` を通じた自動スクロール、またはユーザーがスクロールしているあいだの観測。PNG の結合は Rust で行います。ホバーだけの変化と逆方向のスクロールは二重に追加しません。
- *QR スキャン*: `rqrr` を使用した Rust での QR コードデコード。
- *文字認識*: Rust の `ocr` クレートによるオフラインの PP-OCRv6。Fast は 49 言語に対応し、日本語は含みません。Balanced と Accurate は 50 言語に対応します。モデルファイルは `$XDG_DATA_HOME/remya-screen-capture/ocr` に置かれます。
- *色のサンプル*: カラーピッカー用の静止フレームは、Rust で RGBA8 にデコードされます。
- *録画*: GPU Screen Recorder バックエンド。セットアップバーは、マイク音声がオンの間、マイクの入力デバイスを一覧します。
- *画面ルーラー*: 1 つの出力上で端にスナップし、論理ピクセル（出力スケールで割った値）または物理ピクセルで表示します。
- *動画エディター*: フレーム単位の正確なプレビューに `libmpv`、トリミングと書き出しに `ffmpeg` を使用。
- *クリップボード*: `wl-clipboard` 経由の Wayland クリップボード。

= 依存関係

#table(
  columns: 2,
  table.header([用途], [Arch パッケージ]),
  [スクリーンショット、クリップボード、UI], [`grim`、`wl-clipboard`、`gtk-layer-shell`、`wayland`、`wayland-protocols`、`inter-font`、`fontconfig`],
  [録画および動画エディター], [`gpu-screen-recorder`、`ffmpeg`、`mpv`、`libepoxy`],
)

= バックグラウンドサービス

任意の `top.remya.screen_capture.gui.service` ユーザーユニットにより、ウォームプロセス（`--background`）を常駐させてオーバーレイを即座に表示できます。デフォルトで有効になっており、`startup` 設定ページの `resident-startup` 設定に従います。

= 技術スタック

Flutter 3.50.2、Rust 2024、GPU Screen Recorder、libmpv、FFmpeg。PolyForm Noncommercial 1.0.0 ライセンス。

ブリッジの再生成を含む、ソースからのビルドは #link("/docs/screen-capture/development")[開発] にあります。

ソース: #link("https://github.com/remya-apps/remya-screen-capture")[remya-apps/remya-screen-capture]。
