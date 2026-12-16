#import "/components.typ": *

#title[開発]

Launcher リポジトリの構成、ビルドに必要なもの、実行する確認です。サービスと順位付けは #link("/docs/launcher/internals")[設定と内部構造] にあります。フラグは #link("/docs/launcher/cli")[コマンドライン] にあります。リリース時の測定は #link("/docs/launcher/benchmark")[ベンチマーク] です。

= 技術スタック

- *Flutter* は FVM で 3.50.2 にピンされています。UI は Material Design 3 Expressive（`material_ui`）です。共有コントロールは `remya_ui` から、ファイルとフォルダーのアイコンは `remya_file_icons` から来ます。
- *Rust* は 2024 edition で、リポジトリ直下の Cargo ワークスペースにあり、チャンネルは `rust-toolchain.toml` に従います。
- `core` クレートは、共有の検索順位モデルです。I/O も依存関係もないため、アプリ、ファイル、ウェブのスコアを直接比べられます。
- 常駐ヘルパーとオンデマンドのサイドカーは、ローカルの Unix ソケットと構造化された stdio で Flutter と話します。`remya-launcher-clipboard` と `remya-launcher-apps` は systemd ユーザーサービスです。電卓、ファイル、ウェブは、検索が必要としたときに起動します。
- *GTK と `gtk-layer-shell`* は、オーバーレイ、入力メソッドの処理、装飾のない `--settings` ウィンドウを担います。layer-shell ライブラリは動的リンクのままです。
- *Remy'a Core* には、共有テーマ、フォント、Launcher の環境設定のため、`remya_client` と `remya_ui` 経由で `top.remya.Core1` として到達します。

#raw("Flutter UI (overlay, previews, settings)\n        │  Unix sockets and stdio\nRust workspace\n  core         ranking model, no I/O\n  apps         resident application index\n  clipboard    resident Wayland clipboard watcher\n  files, web, calculator    on-demand sidecars\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, preferences", block: true)

= リポジトリ

- `lib/main.dart` と `lib/app.dart` は、フラグを解析し、ルートウィジェットを組み立てます。
- `lib/features/` には、`launcher`、`apps`、`windows`、`files`、`web`、`clipboard`、`calculator`、`emoji`、`preview` があります。
- `lib/src/rust/` には、`core`、`apps`、`clipboard`、`calculator`、`files`、`web` があります。
- `linux/` は、GTK ランナーとデスクトップのメタデータです。
- `packaging/aur/` には、Arch のレシピがあります。
- `showcase/` は README の図を描画します。`showcase/README.md` を参照してください。
- `benchmark/run.py` はリリースベンチマークです。`tool/install.py` はバンドルとユーザーサービスをインストールします。

= セットアップ

- FVM。Flutter SDK は `.fvmrc` でピンされています。
- `rustup` の Rust。
- 開発中の兄弟チェックアウト `../remya-core`。`remya_client`、`remya_ui`、`remya_file_icons` 用です。リリースバンドルには不要です。
- 実際のセッションでは、インストールされ動作している Remy'a Core。

#table(
  columns: 2,
  table.header([パッケージ], [用途]),
  [`gtk3`, `gtk-layer-shell`, `wayland`, `libxkbcommon`, `fontconfig`], [オーバーレイ、GTK ランナー、入力、フォント。],
  [`ripgrep`], [ファイル内容の検索。],
  [`wl-clipboard`], [結果からファイルまたはテキストをコピーします。],
  [`clang`, `cmake`, `ninja`, `python`], [ネイティブランナーと `tool/install.py`。],
  [`inter-font`, `ttf-jetbrains-mono`, `noto-fonts-emoji`, `noto-fonts-cjk`], [表示、等幅、絵文字、CJK 向けの任意の既定。],
)

#raw("fvm install\nfvm flutter pub get --enforce-lockfile", block: true, lang: "fish")

= チェック

デバッグとリリースの Flutter ビルドは、一時的なネイティブエンジンのファイルを共有するため、一度に 1 つずつ実行してください。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\npython -m unittest tool.test_install\n\ncargo fmt --all -- --check\ncargo clippy --locked --workspace --all-targets -- -D warnings\ncargo test --locked --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` は、Rust または Dart のファイルが 800 行を超えると警告します。入力メソッドやドラッグアンドドロップを含む、インストール後のデスクトップ上の動作は、ウィジェットテストだけでは足りず、動作中のバンドルに対して確認します。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

ベンチマークは実際のウィンドウを数分間開閉し、高速起動を切り替えます。その後、環境設定とプリウォームのユニットを元に戻します。使っているマシンで実行する前に #link("/docs/launcher/benchmark")[ベンチマーク] を見てください。
