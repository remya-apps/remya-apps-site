#import "/components.typ": *

#title[インストールと更新]

#app-meta("screen-capture")

Screen Capture には #link("/docs/core")[Remy'a Core] `v0.4.0` が必要です。先に Core をインストールまたは更新してから、Screen Capture を導入してください。

= インストール

#tabs(
  tab("Arch Linux (AUR)", [
    Core と Screen Capture をビルド済みバイナリパッケージとしてインストールします:
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
    またはソースからビルドします:
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
    必要なシステムパッケージをインストールします（2 行目は画面録画と動画エディターを使う場合にのみ必要です）:
    #raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")
  ]),
  tab("その他の Linux（リリースアーカイブ）", [
    先に Core をインストールし、#link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[GitHub Releases] から `remya_screen_capture-0.5.0-linux-x86_64.tar.zst` と `SHA256SUMS` をダウンロードして次を実行します:
    #archive-install("screen-capture")
    ディストリビューションに `grim`、`wl-clipboard`、`gtk-layer-shell`、`wayland`、`inter-font`、`fontconfig` が用意されていることを確認してください。画面録画と動画トリミングを使う場合は、`gpu-screen-recorder`、`ffmpeg`、`mpv`、`libepoxy` も必要です。
  ]),
)

= キーボードバインドの設定

以下の行を Hyprland の設定（`~/.config/hypr/hyprland.lua`）に追加すると、キーを押して Screen Capture を開けます:

```lua
-- Screenshot
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("remya_screen_capture"))

-- Screen recording (press again to stop)
hl.bind("SUPER + R", hl.dsp.exec_cmd("remya_screen_capture record"))

-- Color picker
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("remya_screen_capture color"))

-- Current screen, text and QR
hl.bind("Print", hl.dsp.exec_cmd("remya_screen_capture screen"))
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("remya_screen_capture text"))
hl.bind("SUPER + SHIFT + Q", hl.dsp.exec_cmd("remya_screen_capture qr"))
```

#tip[
  何も起こらない場合、Hyprland がアプリを見つけられていない可能性があります。`remya_screen_capture` をフルパス `~/.local/bin/remya_screen_capture` に置き換えてください。
]

#table(
  columns: 2,
  table.header([ショートカット], [動作]),
  [#kbd("Super") + #kbd("Shift") + #kbd("S")], [スクリーンショットを撮影します。],
  [#kbd("Super") + #kbd("R")], [録画する領域を選択するか、実行中の録画を停止します。],
  [#kbd("Super") + #kbd("Shift") + #kbd("C")], [カラーピッカーを開きます。],
  [#kbd("Print")], [ポインター下の画面をキャプチャします。],
  [#kbd("Super") + #kbd("Shift") + #kbd("T")], [領域またはウィンドウからテキストをコピーします。],
  [#kbd("Super") + #kbd("Shift") + #kbd("Q")], [領域またはウィンドウ内の QR コードを読み取ります。],
)

アプリ内のショートカットは #link("/docs/screen-capture/screenshots")[スクリーンショット]、#link("/docs/screen-capture/recording")[画面の録画]、#link("/docs/screen-capture/color-picker")[カラーピッカー] の各ページに記載されています。

= 更新

AUR ヘルパー（例: `paru -Syu`）で更新するか、新しいリリースでアーカイブ手順を繰り返してください。
