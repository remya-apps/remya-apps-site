#import "/components.typ": *

#title[開発]

Core のビルド方法と、実行する確認です。プロジェクトの構成要素は #link("/docs/core/architecture")[アーキテクチャ] にあります。2 つの測定は #link("/docs/core/benchmark")[ベンチマーク] にあります。

= ビルドするもの

Core は、Flutter を使わないデーモンと、コンパイルされた Dart コマンドです。`cargo build --release` は `remyad` と `remya-core-update` を生成します。`fvm dart compile exe tool/remya_cli.dart` は `remya` を生成します。リリースアーカイブには、その 3 つのバイナリ、D-Bus アクティベーションのテンプレート、アップデーターの polkit ルール、ライセンス、ドキュメントの入力が含まれます。GUI は含みません。

アプリケーションは `packages/` の Dart パッケージに依存します。`remya_client`（Flutter なし）、`remya_ui`（テーマと設定コントロール）、`remya_file_icons`（ファイルとフォルダーのアイコン）です。開発中、それらのパッケージはパス依存です。公開されるアプリは Core のタグをピンします。

1 つのアプリケーションの環境設定ロジックをデーモンに置かないでください。アプリは `remya/apps/<id>.json` の自身の登録にキーを追加します。

= セットアップ

- `rust-toolchain.toml` のチャンネル上にある、`rustup` の Rust。
- `remya` とパッケージ用に、`.fvmrc` で Dart SDK をピンした FVM。
- 通常のユーザーセッション。デーモンは root ではありません。特権が必要な作業は別のアップデーターを通り、Settings が一度認可されたあとだけです。

`--debug-root <repo>` で始めたデバッグ実行は `<repo>/config/…` を読みます。通常の実行は `$XDG_CONFIG_HOME/remya/` を使います。

= NixOS

開発シェル、プライベートな D-Bus のスモークテスト、Hyprland の仮想マシンでアプリと並べて Core を動かす方法は、#link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/nixos-debug.md")[NixOS のデバッグ] にあります。自動輝度は `python tests/auto_brightness_smoke.py` で確認できます。隔離したバス上の偽のセンサーを使います。

= チェック

#raw("(cd packages/remya_client && fvm dart analyze)\n(cd packages/remya_ui && fvm flutter analyze)\n(cd packages/remya_file_icons && fvm flutter analyze && fvm flutter test)\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace", block: true, lang: "fish")

`python tool/check_source_length.py` は、Rust または Dart のファイルが 800 行を超えると警告します。システム書き込みのテストは、隔離した XDG ルートと隔離した GSettings の状態を使います。マシンの Hyprland 設定を編集してはなりません。

3 つのバイナリ、アクティベーションファイル、ユーザーユニットのソースインストールは、リリースビルドから `python tool/install.py` です。任意の Arch アップデーターは、別の明示的な手順です。`sudo python tool/install_system_updater.py`。Core のインストールやアップグレードでは、GUI はインストールされません。
