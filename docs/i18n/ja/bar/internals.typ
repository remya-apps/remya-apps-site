#import "/components.typ": *

#title[設定と内部構造]

= 技術スタック

Bar は Flutter（3.47.9）と Material Design 3 Expressive、および Rust（2024 edition）と `gtk-layer-shell` で構築されています。単一の Flutter エンジンがモニターごとのバー、フローティングのホバー／クリックカード（`BarPopup`）、ツールチップ、スタンドアロン設定ウィンドウを駆動します。

各バーは自身の GDK モニター上で `top` または `bottom` 端に 40 論理ピクセルの排他的レイヤーを確保します。

= ファイルとサービス

インストール時の配置:

- バンドルを `$XDG_DATA_HOME/remya/remya_bar/` 配下に配置します。
- `remya_bar` を `~/.local/bin` に追加します。
- Bar の環境設定スキーマを Core の `$XDG_DATA_HOME/remya/apps/remya-bar.json` に登録します（環境設定は Core 経由で `AppPreferences('remya-bar')` として読み取られます）。
- `graphical-session.target` 配下でユーザーユニット `top.remya.bar.service` を有効化します。

通知履歴は SQLite に保存されます。シェルフの状態は `$XDG_STATE_HOME/remya/bar/shelf.json` です。貼り付けた画像はその隣の `shelf-images/` に置かれ、シェルフから外れ、取り消しでも戻せなくなったあとに削除されます。

= 依存関係

- *必須*: `gtk-layer-shell`（動的リンク、LGPL）、`wayland`、`libxkbcommon`、`sqlite`、`inter-font`、`noto-fonts-cjk`、`networkmanager`、`bluez`、および Remy'a Core。
- *任意*: `nvidia-utils`（NVIDIA GPU メトリクス用に NVML 経由で使用する `libnvidia-ml.so.1`）および `codexbar-cli`（AI 使用量リング用の `codexbar` バイナリ）。

その他の連携: メディアは MPRIS を使用し、トレイはネイティブの StatusNotifierItem（SNI）ホストおよび DBusMenu クライアントです。ソフトウェア減光は `hyprsunset` を使用し、Google カレンダー、Google ToDo リスト、Google プロフィール画像同期は Core の Google OAuth 連携を使用します。クイック設定は、輝度スライダーから Core の自動輝度を切り替えられます。

= レイヤー名前空間と CLI

通知パネルとサイドバーはレイヤー名前空間 `top.remya.bar/notifications-panel` と `top.remya.bar/sidebar` を使用します。これらに対して Hyprland の `layersIn` アニメーションを無効にしてください（#link("/docs/bar/install")[インストールと更新] を参照）。

コマンドラインフラグ、設定ページ ID、D-Bus ショートカットシグナルについては #link("/docs/bar/cli")[コマンドライン] を参照してください。ソースからのビルドは #link("/docs/bar/development")[開発] にあります。
