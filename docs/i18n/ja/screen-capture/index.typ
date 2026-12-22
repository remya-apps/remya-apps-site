#import "/components.typ": *

#title[概要]

Remy'a Screen Capture は、スクリーンショット、スクロールキャプチャ、オフラインの文字認識、QR スキャン、注釈エディター、動画トリマー付きの画面録画、カラーピッカー、画面ルーラーを 1 つのキーボード中心の Hyprland アプリにまとめたツールです。

#warning[
  Screen Capture は *Beta* 段階です。併せて #link("/docs/core")[Remy'a Core] がインストールされている必要があります。
]

#showcase("/showcase/screen-capture/image-editor.svg", "スクリーンショットの上に描画ツールがある注釈エディター", caption: [注釈エディターはスクリーンショットに描き込みます。スポットライトと角丸の矩形も含みます。])

= 主な特徴

- *あらゆるスクリーンショットに対応*: 任意の領域、単一ウィンドウ、ポインター下の画面、または自動または手動のスクロールによる長いページ全体をキャプチャします。
- *一瞬を逃さない*: ショートカットを押した瞬間に画面が静止するため、開いているメニューやホバー効果もそのまま撮影できます。
- *内蔵ツールとエディター*: 注釈付け、切り抜き、文字認識、QR コードの読み取りを行い、アプリを離れずにコピーや保存ができます。文字認識はオフラインで動作します。
- *画面録画*: システム音声と選んだマイクを入れて録画し、録画中に画面上へ直接描画し、MP4、WebM、GIF、または MKV にトリミングして書き出せます。
- *カラーピッカー*: 任意のピクセルを拡大し、9 種類のカラー形式でコピーできます。
- *画面ルーラー*: 距離や面積を測り、近くの端にスナップし、論理ピクセルまたは物理ピクセルでサイズを読めます。

= はじめに

+ #link("/docs/screen-capture/install")[Screen Capture をインストール] し、Hyprland で #link("/docs/screen-capture/install#set-up-keyboard-bindings")[キーに割り当て] ます。
+ #link("/docs/screen-capture/screenshots")[スクリーンショットエディター]、#link("/docs/screen-capture/recording")[画面録画]、#link("/docs/screen-capture/color-picker")[カラーピッカー]、#link("/docs/screen-capture/ruler")[画面ルーラー] の使い方を確認してください。
+ #link("/docs/screen-capture/benchmark")[ベンチマーク] は、このリリースの領域オーバーレイと常駐メモリを測ります。
