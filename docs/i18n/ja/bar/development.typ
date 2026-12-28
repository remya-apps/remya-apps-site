#import "/components.typ": *

#title[開発]

Bar リポジトリの構成、ビルドに必要なもの、実行する確認です。実行時のファイルとコマンドラインは #link("/docs/bar/internals")[設定と内部構造] と #link("/docs/bar/cli")[コマンドライン] にあります。リリース時の測定は #link("/docs/bar/benchmark")[ベンチマーク] です。

= 技術スタック

- *Flutter* は FVM で 3.47.9 にピンされ、UI は Material Design 3 Expressive（`material_ui`）です。Flutter 3.50.2 は、Mesa EGL で Wayland フレームを出すときにクラッシュすることがあります。ライブの Hyprland セッションで #link("https://github.com/remya-apps/remya-bar/blob/v0.7.0/test/bar_window_smoke.py")[`test/bar_window_smoke.py`] を実行するまで、ピンを上げないでください。
- *Rust* は 2024 edition で、リポジトリ直下の Cargo ワークスペースにあり、チャンネルは `rust-toolchain.toml` に従います。
- *`flutter_rust_bridge` 2.13.0* は、手書きの 2 つのクレートを Flutter につなぎます。`remya_bar_hyprland`（Hyprland IPC）と `remya_bar_system`（キャッシュした `/proc`、sysfs、GPU、MPRIS）です。生成されたブリッジのコードは手で編集しません。
- *GTK と `gtk-layer-shell`* は、モニターごとのバーウィンドウ、フローティングの `BarPopup` ホスト、スタンドアロンの `--settings` ウィンドウを担います。layer-shell ライブラリは LGPL で、動的リンクのままです。
- *Remy'a Core* には、セッションバス上の `top.remya.Core1` として、`remya_client` と `remya_ui` 経由で到達します。Core は共有テーマと Bar の環境設定を保存します。1 つの Flutter エンジンが、すべてのモニター、ポップアップ、設定ウィンドウを描画します。

#raw("Flutter UI (bars, popups, settings)\n        │  flutter_rust_bridge\nRust workspace\n  hyprland   Hyprland socket IPC and events\n  system     /proc, sysfs, GPU, MPRIS, tray\n        │  D-Bus top.remya.Core1\nremyad     theme, preferences, Google account", block: true)

= リポジトリ

- `lib/main.dart` と `lib/app.dart` は、プロセスを起動し、ルートウィジェットを組み立てます。
- `lib/features/<feature>/` は、各機能の UI、状態、データアクセスを一緒に置きます。機能にはワークスペース、シェルフ、天気、時刻、通知、トレイ、リソース、サイドバーがあります。
- `lib/src/rust/` にはクレートがあります。`hyprland`、`system`、空の `core` クレート、生成されたブリッジクレートです。
- `linux/` は、ネイティブの GTK ランナー、layer-shell のセットアップ、パッケージングです。
- `linux/packaging/remya-bar.json` は、Core がインストールする環境設定スキーマです。
- `showcase/` は、実際のウィジェットから README の図を描画します。`showcase/README.md` を参照してください。
- `benchmark/run.py` はリリースベンチマークです。`tool/install.py` はバンドルと systemd ユーザーユニットをインストールします。
- `assets/icons/` には、アプリアイコンと機能アイコンがあります。

= セットアップ

- FVM。Flutter SDK は `.fvmrc` でピンされています。
- `rustup` の Rust。ワークスペースのツールチェーンファイルが適用されます。
- 開発中の兄弟チェックアウト `../remya-core`。`packages/remya_client`、`packages/remya_ui`、`packages/remya_file_icons` を供給します。コンパイル済みのリリースバンドルには、そのチェックアウトは不要です。
- 実際のセッションでは、インストールされ動作している Remy'a Core（`top.remya.Core1` のアクティベーションと `top.remya.core.service`）。

ビルドと実行に使う Arch パッケージ:

#table(
  columns: 2,
  table.header([パッケージ], [用途]),
  [`gtk-layer-shell`, `wayland`, `libxkbcommon`, `wayland-protocols`], [レイヤーシェルのサーフェス、入力、`wayland-scanner`。],
  [`sqlite`], [通知履歴。],
  [`wl-clipboard`], [任意。シェルフでのコピーと貼り付け。クリップボードの画像も含みます。],
  [`inter-font`, `noto-fonts-cjk`], [UI の書体と CJK のフォールバック。CJK はビルド時には任意です。],
  [`networkmanager`, `bluez`], [クイック設定のネットワークと Bluetooth の切り替え。],
  [`nvidia-utils`], [任意。NVIDIA GPU メトリクス用の `libnvidia-ml.so.1`。],
  [`codexbar-cli`], [任意。AI クォータ用の `codexbar` バイナリ。],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

ブリッジの API を変えたあとは、`PATH` にある `flutter_rust_bridge_codegen` 2.13.0 と `cargo-expand` で、両方のブリッジを再生成します。FVM の Flutter SDK を使ってください。

#raw("PATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\nPATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.system.yaml\nfvm dart format lib/src/rust/hyprland_bridge lib/src/rust/system_bridge\ncargo fmt --all", block: true, lang: "fish")

= チェック

変更に合う確認を実行してください。デバッグとリリースの Flutter ビルドは、一時的なネイティブエンジンのファイルを共有するため、同時には実行しないでください。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug\ncmake --build build/linux/x64/debug --target bar_lifecycle_test\nbuild/linux/x64/debug/bundle/bar_lifecycle_test\npython test/bar_window_smoke.py", block: true, lang: "fish")

`bar_lifecycle_test` は、ネイティブウィンドウの寿命を扱います。`bar_window_smoke.py` は、動作中の Hyprland セッションが必要で、レイヤーサーフェスを確認します。`python tool/check_source_length.py` は、Rust または Dart のファイルが 800 行を超えると警告します。

リリースのインストールは次のとおりです。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`tool/install.py` は XDG データホームの下へインストールし、グラフィカルセッション向けに `top.remya.bar.service` を有効にして、再起動します。そのユニットが日常のバーであるマシンでは、自分で起動した開発用の追加プロセスだけを止めてください。
