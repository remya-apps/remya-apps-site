#import "/components.typ": *

#title[コマンドライン]

実行ファイルは `remya_screen_capture` で、`~/.local/bin` にインストールされます。キャプチャ操作はサブコマンドです。コマンドがない場合、Screen Capture は領域モードを開きます。`--record`、`--color-picker`、`--mode color` は受け付けなくなりました。

#table(
  columns: 2,
  table.header([コマンド], [動作]),
  [`remya_screen_capture` / `region`], [領域オーバーレイを開きます。左ドラッグのあと、Copy、Edit、Scrolling を選べます。スクロールは自動または手動です。クリックすると画面全体をコピーします。],
  [`remya_screen_capture window`], [ウィンドウモードでオーバーレイを開きます。],
  [`remya_screen_capture text`], [領域を選択してそのテキストをコピーするか、ウィンドウをクリックします。],
  [`remya_screen_capture qr`], [領域を選択して QR コードを読み取るか、ウィンドウをクリックします。],
  [`remya_screen_capture screen`], [ポインター下の画面をキャプチャし、結果バーを表示します。選択オーバーレイはありません。],
  [`remya_screen_capture record`], [録画領域の設定を開くか、実行中の録画セッションを切り替えます。],
  [`remya_screen_capture color`], [カラーピッカーモードで直接起動します。],
  [`remya_screen_capture ruler`], [ポインター下の画面で距離と面積を測ります。],
  [`remya_screen_capture --settings [page]`], [設定を開きます。任意でページを指定できます: `recording`、`color-picker`、`text-recognition`、`screenshot`、`startup`、`language`、`material-theme`。],
  [`remya_screen_capture --background`], [高速起動が有効な場合に `top.remya.screen_capture.gui.service` が使用する常駐ウォームプロセスを起動します。],
)

`--background` はコマンドや `--settings` と組み合わせられません。不明なコマンドまたは設定ページはステータス 64 で終了します。
