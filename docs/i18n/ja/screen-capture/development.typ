#import "/components.typ": *

#title[開発]

Screen Capture リポジトリの構成、ビルドに必要なもの、実行する確認です。環境設定とキャプチャパイプラインは #link("/docs/screen-capture/internals")[設定と内部構造] にあります。サブコマンドは #link("/docs/screen-capture/cli")[コマンドライン] にあります。リリース時の測定は #link("/docs/screen-capture/benchmark")[ベンチマーク] です。

= 技術スタック

- *Flutter* は FVM で 3.50.2 にピンされ、UI は Material Design 3 Expressive（`material_ui`）です。
- *Rust* は 2024 edition で、リポジトリ直下の Cargo ワークスペースにあり、チャンネルは `rust-toolchain.toml` に従います。
- *`flutter_rust_bridge` 2.13.0* は、`capture` と `ocr` クレートを公開します。`capture` は Wayland のフレームキャプチャ、PNG エンコード、QR のデコード、スクロールのつなぎ合わせを行います。`ocr` はオフラインの PP-OCRv6 を実行します。生成されたブリッジのコードは手で編集しません。
- *GTK と `gtk-layer-shell`* は、モニターごとのオーバーレイ、フローティングツールバー、装飾のないエディターと設定ウィンドウを担います。
- 録画は GPU Screen Recorder を使います。動画エディターは、プレビューに `media_kit` 経由の `libmpv` を、サムネイルと書き出しに FFmpeg を使います。
- *Remy'a Core* には、共有テーマ、フォント、インターフェース言語、Screen Capture の環境設定のため、`remya_client` と `remya_ui` 経由で `top.remya.Core1` として到達します。

#raw("Flutter UI (overlays, editors, ruler, settings)\n        │  flutter_rust_bridge 2.13.0\nRust workspace\n  capture    Wayland frames, PNG, QR, scrolling stitches\n  ocr        offline PP-OCRv6\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, language, preferences", block: true)

= リポジトリ

- `lib/main.dart` と `lib/app.dart` は、サブコマンドを振り分け、常駐プロセスを起動し、テーマを適用します。
- `lib/features/` には、`screenshot`、`image_editor`、`text_recognition`、`recording`、`video_editor`、`color_picker`、`ruler`、`settings`、`capture_controls` があります。
- `lib/src/rust/` には、`capture`、`ocr`、`core` があります。`lib/src/rust_bridge/` は生成された Dart 側です。
- `linux/` は、ネイティブランナーと、`remya-screen-capture.json` を含むデスクトップのパッケージングです。
- `showcase/` は README の図を描画します。`showcase/README.md` を参照してください。
- `benchmark/run.py` はリリースベンチマークです。`tool/install.py` はバンドルをインストールします。

= セットアップ

- FVM。Flutter SDK は `.fvmrc` でピンされています。
- `rustup` の Rust。
- 開発中は、Core `v0.7.0` の兄弟チェックアウト `../remya-core`。`remya_client` と `remya_ui` 用です。リリースバンドルには不要です。
- 実際のセッションでは、インストールされ動作している Remy'a Core。

#table(
  columns: 2,
  table.header([パッケージ], [用途]),
  [`grim`, `wl-clipboard`], [Wayland キャプチャのフォールバックと、クリップボード。],
  [`gtk-layer-shell`, `wayland`, `wayland-protocols`], [オーバーレイとネイティブランナー。],
  [`fontconfig`], [エディターのフォント一覧。],
  [`gpu-screen-recorder`], [ハードウェアによる画面録画。],
  [`ffmpeg`, `mpv`, `libepoxy`], [プレビュー、タイムラインのサムネイル、書き出し。],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

ブリッジの API を変えたあとは、codegen 2.13.0 で再生成し、両側をフォーマットします。

#raw("flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\ncargo fmt --all\nfvm dart format lib/src/rust_bridge", block: true, lang: "fish")

= チェック

デバッグとリリースの Flutter ビルドは、一時的なネイティブエンジンのファイルを共有するため、一度に 1 つずつ実行してください。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` は、Rust または Dart のファイルが 800 行を超えると警告します。テストスイートが合格しても、オーバーレイが正しいモニターに出たことは分かりません。変更したショートカットは、動作中の Hyprland セッションで確認してください。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

ベンチマークは、すべてのディスプレイで領域オーバーレイを繰り返し開き、高速起動を切り替えます。その後、環境設定とプリウォームのユニットを元に戻します。使っているマシンで実行する前に #link("/docs/screen-capture/benchmark")[ベンチマーク] を見てください。
