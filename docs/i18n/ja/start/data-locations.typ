#import "/components.typ": *

#title[データの保存場所]

Remy'a は XDG ベースディレクトリレイアウトに従います。絶対パスの XDG 変数のみが参照され、相対値が指定された場合は `$HOME` 配下のデフォルトにフォールバックします。

#table(
  columns: 2,
  table.header([用途], [デフォルトの保存場所]),
  [システム設定], [`~/.config/remya/system/`（自動輝度を初めて保存したあとは `auto-brightness.toml` を含む）],
  [共有テーマ、時刻と日付の形式、フォント、アクセント、Google アカウントおよび AI 設定], [`~/.config/remya/shared/`],
  [アプリ環境設定（Core が管理）], [`~/.config/remya/<app>/settings.toml`],
  [アプリ環境設定の登録情報], [`~/.local/share/remya/apps/<id>.json`],
  [デーモン状態および SQLite データベース], [`~/.local/state/remya/`（カメラ測定がカメラを復元するあいだ、Core は一時的に `auto-brightness-camera.json` を保持することがあります）],
  [キャッシュ（アバター、プレビュー、カレンダー）], [`~/.cache/remya/`],
)

= 常駐サービス

これらは `systemd` ユーザーセッション配下で、`graphical-session.target` にバインドされて動作します:

- `top.remya.core.service` — Core デーモン。`top.remya.Core1` セッション D-Bus サービスも提供します。
- `top.remya.bar.service` — Remy'a Bar。
- `top.remya.launcher.apps.service`、`top.remya.launcher.clipboard.service`、`top.remya.launcher.gui.service` — Launcher のアプリインデックス、Wayland クリップボード履歴、およびオプションの常駐 GUI サービス。

共有スキーマと `top.remya.Core1` インターフェースの互換性を保つため、他のアプリより先に Core をインストールまたはアップグレードしてください。設定モデルと API の詳細は #link("/docs/core")[Core] を参照してください。
