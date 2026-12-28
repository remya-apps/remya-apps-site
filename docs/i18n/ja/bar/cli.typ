#import "/components.typ": *

#title[コマンドライン]

実行ファイルは `remya_bar` で、`~/.local/bin` にインストールされます。

= コマンドとフラグ

#table(
  columns: 2,
  table.header([コマンド], [動作]),
  [`remya_bar`], [接続されているすべてのモニターで Remy'a Bar を起動するか、すでに実行中のインスタンスをアクティブ化します。],
  [`remya_bar --settings [page]`], [スタンドアロン設定ウィンドウを開きます。任意で下記のページ ID を指定して直接そのページへ移動できます。],
  [`remya_bar timer`], [カウントダウンを一覧表示するか、長さ（タイマー）または時刻（アラーム）で追加します。`pause`、`resume`、`cancel`、`snooze`、`pin`、`wait` は実行中のバーを操作します。],
  [`remya_bar stopwatch`], [ストップウォッチを開始、切り替え、ラップ、またはリセットします。動詞がない場合は、動作中かどうかを表示します。],
  [`remya_bar shelf`], [ステージしたファイルとテキストを一覧表示します。`add`、`copy`、`open`、`rm`、`clear`、`paste`、`show` でシェルフを管理します。`paste` はファイル、テキスト、またはクリップボードの画像をステージします。],
)

タイマー、ストップウォッチ、シェルフのコマンドは、すでに起動しているバーと通信します。バー自体は起動しません。Bar が起動していない場合は "Remy'a Bar is not running" で終了します。

= 設定ページ ID

#table(
  columns: 2,
  table.header([ページ ID], [ページ]),
  [`layout`], [Layout],
  [`sidebar`], [クイック設定タイルと任意のカスタムコマンド],
  [`osd`], [On-screen display（最小 `hyprsunset` ガンマ値を含む）],
  [`weather`], [Weather],
  [`calendar`], [Calendar],
  [`notifications`], [Notifications],
  [`ai-ring`], [AI quota rings],
  [`tasks`], [Tasks],
  [`language`], [共有のインターフェース言語],
  [`material-theme`], [共有 Material テーマ（Core 経由で同期）],
  [`account`], [Google アカウントと共有プロフィール画像],
  [`formats`], [他の Remy'a アプリと共有する時刻と日付の形式],
)

= D-Bus ショートカットシグナル

Bar はセッションバス上のオブジェクトパス `/top/remya/bar` で、`top.remya.bar.Shortcuts` インターフェースのシグナルを待ち受けます。各シグナルは引数として Hyprland インスタンスシグネチャ（`$HYPRLAND_INSTANCE_SIGNATURE`）を受け取ります:

#table(
  columns: 2,
  table.header([シグナル], [効果]),
  [`ToggleSidebar`], [クイック設定サイドバーを切り替え],
  [`VolumeUp` / `VolumeDown`], [音量を変更し OSD を表示],
  [`VolumeMute`], [ミュートを切り替え OSD を表示],
  [`BrightnessUp` / `BrightnessDown`], [輝度を変更し OSD を表示],
)

例:

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

すぐに使える Hyprland キーバインドについては #link("/docs/bar/install")[インストールと更新] を参照してください。
