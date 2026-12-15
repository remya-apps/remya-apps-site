#import "/components.typ": *

#title[画面ルーラー]

`remya_screen_capture ruler` は画面の一部を測ります。Screen Capture がインストールされているとき、Bar のクイック設定から同じツールを開けます。自分のキーに割り当てたい場合は、#link("/docs/screen-capture/install#set-up-keyboard-bindings")[インストールと更新] からバインドしてください。

ルーラーはポインター周辺で最も近い端を見つけ、選択した領域を近くの端にスナップします。計測結果は画面上に残して別の計測と比較でき、コピーもできます。スケールされたディスプレイでは、論理ピクセル（Hyprland のレイアウトサイズ）と物理ピクセル（画面そのもののピクセル）を切り替えられます。

#showcase("/showcase/screen-capture/screen-ruler.svg", "横長の計測と保存した正方形タイルを表示する画面ルーラー", caption: [ルーラーは選択した領域を表示し、以前の計測を画面上に残せます。])
