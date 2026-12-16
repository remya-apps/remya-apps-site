#import "/components.typ": *

#title[開発]

Settings リポジトリの構成と、実行する確認です。ウィンドウが実行時に行うことは #link("/docs/settings/internals")[内部構造] にあります。フラグは #link("/docs/settings/cli")[コマンドライン] にあります。

= このプロセスの役割

Settings は #link("/docs/core")[Remy'a Core] の、閉じると終わる Flutter クライアントです。ウィンドウを閉じるとプロセスが終わり、エンジンを解放します。`remyad` は止まりません。ナビゲーションは `Get("catalog")` から、ページの内容は `Get("page:<id>")` から、検索は Core の `Search` から来ます。Settings はカタログのコピーを自分では持ちません。

プロセス内の Rust は、`lib/src/rust/camera_preview/` にあるカメラプレビューのラッパーだけです。`flutter_rust_bridge` 2.13.0 でつながっています。生成コードは `lib/src/rust/camera_bridge/` にあり、手で編集せず再生成します。システムへの書き込みを含め、それ以外はすべて Core にあります。Bar や、読み取りが中心の別のクライアントからの要求が、認可のプロンプトを出してはなりません。尋ねるのは Settings です。

Bar、Launcher、Screen Capture に属する環境設定は、ここでは編集しません。Remy'a apps のページは、それらの登録を一覧し、各アプリ自身の設定ウィンドウを開きます。

= リポジトリ

#raw("Cargo.toml                         Rust workspace\nlib/main.dart, lib/app.dart         startup, composition, theme\nlib/features/<feature>/             one feature's UI, state and data\nlib/src/rust/camera_preview/        camera preview wrapper\nlib/src/rust/camera_bridge/         generated Dart bridge\nassets/                             icons and license notices\nlinux/                              GTK runner and packaging templates\ndocs/                               GUI client notes\ntest/                               controllers, widgets, catalog loader\ntool/                               installer and Rust notice generator", block: true)

= セットアップ

- FVM。Flutter SDK は `.fvmrc` でピンされています。
- `rustup` の Rust。rustfmt と Clippy は `rust-toolchain.toml` から来ます。
- `.github/workflows/linux.yml` がピンするリビジョンの兄弟チェックアウト `../remya-core`。`remya_client`、`remya_ui`、カメラクレート用です。
- Linux の Flutter ビルドツール: Clang、CMake、Ninja、pkg-config、GTK 3。
- カメラプレビューは、PipeWire と、ベースプラグインを含む GStreamer 1.28 以降へ動的にリンクします。
- D-Bus アクティベーションとシステム連携のための、インストール済み Core。GUI はそれらを同梱しません。

#raw("fvm install\nfvm flutter pub get\nfvm flutter run -d linux", block: true, lang: "fish")

= チェック

変更に合う確認を選んでください。自明でないロジックには焦点を絞ったテストを残し、影響するページをデスクトップで操作してください。解析と成功したウィジェットテストでは、アイコンのグリフが描画されたかは分かりません。アイコンを変えたあとは、再ビルドの前に `.dart_tool/flutter_build/` 配下に生成された `release_bundle_linux-x64_assets.stamp` ファイルを削除し、同梱のアイコンフォントに新しいグリフが含まれるようにしてから、インストールしたウィンドウを見てください。

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\nfvm flutter build linux --debug", block: true, lang: "fish")

デバッグとリリースのビルドは、一時的なネイティブエンジンのファイルを共有するため、一度に 1 つずつ実行してください。Rust の依存関係を変えたあとは、同梱の表記を更新します。

#raw("python tool/generate_rust_notices.py", block: true, lang: "fish")

リリースのインストールは、バンドル、`remya_settings` コマンド、デスクトップエントリ、アイコンを書き込みます。動作中のコピーの置き換えは拒否します。

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`python tool/check_source_length.py` は、Rust または Dart のファイルが 800 行を超えると警告します。
