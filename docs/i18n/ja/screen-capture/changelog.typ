#import "/components.typ": *

#title[変更履歴]

= v0.8.0 #release-date("2026-12-28") #badge("beta", "Beta")

- インターフェースは共有の Remy'a の言語に従います。20 言語から選ぶか、システムの言語のままにします。Language の設定ページは、その選択をすべての Remy'a アプリに適用します。
- キャプチャ、録画、編集、OCR、ルーラー、コマンドライン、保存した設定は `v0.7.1` と同じように動作します。
- Remy'a Core `v0.7.0` が必要です。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[GitHub のリリースノート]

= v0.7.1 #release-date("2026-12-26") #badge("beta", "Beta")

- 複数ディスプレイでのキャプチャオーバーレイが大幅に速く開きます。
- 高速起動はアイドル中のディスプレイ配置の変化を無視するため、次のキャプチャも開始できます。
- Remy'a Core `v0.6.0` が必要です。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[GitHub のリリースノート]

= v0.7.0 #release-date("2026-12-22") #badge("beta", "Beta")

- スクロールキャプチャは手動でスクロールできます。#kbd("M") を押すか *Scroll by hand* を選び、ページをスクロールしてから *Done* を選びます。
- 自動スクロールはポインターをキャプチャの外に保ち、ポインターを使っているあいだは一時停止し、ホイールが回る位置をクリックで選べます。
- 領域オーバーレイはより速く開きます。高速起動はアイドル時のメモリを少なく保ちます。
- Remy'a Core `v0.6.0` が必要です。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[GitHub のリリースノート]

= v0.6.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *画面ルーラー*: `remya_screen_capture ruler` は距離と面積を測ります。近くの端にスナップし、スケールされたディスプレイでは論理ピクセルまたは物理ピクセルで表示できます。
- 録画を始める前に、録画セットアップバーでマイクを選びます。
- スクリーンショットのファイル名はパターンに従います。既定は `Screenshot_{date}_{time}` です。
- 注釈エディターにスポットライトと角丸の矩形が加わりました。
- 保存済み設定が無効な場合、Screen Capture はキャプチャ開始前にそれを報告します。
- Remy'a Core `v0.5.0` が必要です。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[GitHub のリリースノート]

= v0.5.0 #release-date("2026-12-05") #badge("beta", "Beta")

- テキストと QR のキャプチャモードは、領域またはウィンドウから認識したテキスト、またはデコードした QR コードをコピーします。文字認識はオフライン（PP-OCRv6）で、Fast、Balanced、Accurate のモデルがあります。
- `remya_screen_capture screen` はポインター下の画面をキャプチャし、選択オーバーレイなしで結果バーを表示します。
- 注釈エディターはスクリーンショットから色をサンプリングし、各フォントをその書体でプレビューします。
- *破壊的変更:* キャプチャ操作はサブコマンドになりました。`remya_screen_capture --record` は `remya_screen_capture record` に、`remya_screen_capture --color-picker` は `remya_screen_capture color` になりました。スクリプトと Hyprland のキーバインドを更新してください。`--settings [page]` と `--background` は変わりません。新しいコマンドは `window`、`text`、`qr`、`screen` です（`region` は引き続きデフォルトです）。
- キャプチャを閉じると、そのオーバーレイサーフェスが解放されます。
- Remy'a Core `v0.4.0` が必要です。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[GitHub のリリースノート]

= v0.4.2 #release-date("2026-11-28") #badge("beta", "Beta")

- ディスプレイレイアウトの変更は、進行中のスクリーンショットをキャンセルし、キャプチャロックを解放します。
- 選択を閉じると、クリップボード処理の前にロックが解放されるため、次のスクリーンショットがブロックされません。
- ネイティブウィンドウの変更は、GTK が描画を終えるまで待ちます。
- キャプチャバックエンドの起動に失敗したあと、スクリーンショットのショートカットは再試行できます。
- Remy'a Core `v0.3.0` が必要です。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[GitHub のリリースノート]

= v0.4.1 #release-date("2026-11-27") #badge("beta", "Beta")

- 常駐モードでは、スクリーンショットのショートカットが、直前のスクリーンショットの選択とアクションボタンを表示することがありました。
- Remy'a Core `v0.3.0` が必要です。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[GitHub のリリースノート]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- キャプチャオーバーレイを即座に開くため、`top.remya.screen_capture.gui.service`（`--background`）経由のオプションの高速起動（`resident-startup`、デフォルトで有効）を追加しました。
- 左ドラッグ選択で *Copy*（`Ctrl+C`）と *Edit*（`Enter`）の両方を選べるようになり、右ドラッグ選択と右クリックでは *Scan QR*（デコード済みテキストをコピーし、`http`/`https` リンクを開くボタンを提示）を含む選択ツールが開くようになりました。
- 鮮明なマルチ出力プレビュー、独立したカラーピッカーモード、開始ディスプレイに制限された領域ドラッグを追加しました。
- 領域モードでのルーペ横のポインターヒント、オーバーレイフォーカス時の即座の `Esc` 応答、エディター選択ハンドル上のリサイズカーソル、Hyprland の名前付きワークスペース対応、ドッキング中の録画ツールバー用ハンドルを追加しました。
- `remya_ui` の統一された MD3E 選択コントロールを使用するように設定を更新しました（Remy'a Core `v0.3.0` が必要）。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[GitHub のリリースノート]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- キャプチャ、エディター、設定ウィンドウが表示される前に共有 Material テーマが適用されるようになりました。
- より滑らかな画像編集に加え、動画エディターのタイムラインにコマ送りとトリムハンドルを追加しました。
- 録画ツールバーの音声スイッチを分かりやすくし、ツールバーのドラッグを滑らかにしました。
- ヘルパーが応答しなくなった際のキャプチャ復旧をより確実に行えるようにしました。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[GitHub のリリースノート]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 新しい専用設定ウィンドウ（`remya_screen_capture --settings`）を追加し、録画およびカラーピッカーの環境設定を Remy'a Core で保持するようになりました。
- キャプチャオーバーレイの起動中に画面が静止するようになりました。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[GitHub のリリースノート]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- 初のベータ版: 領域・ウィンドウ・スクロールのスクリーンショット、注釈エディター、ライブ描画付き画面録画、動画トリマーと書き出し、カラーピッカーを搭載。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[GitHub のリリースノート]
