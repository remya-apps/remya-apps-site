#import "/components.typ": *

#title[D-Bus とファイル]

= D-Bus

- *インターフェース*: セッションバス上の `top.remya.Core1`、オブジェクトパス `/top/remya/Core1`。
- *アクティベーション*: `$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` により、必要に応じて `remyad` が起動します。
- *systemd*: `$XDG_DATA_HOME/systemd/user/top.remya.core.service` が `graphical-session.target` 配下で有効化されます。
- *Google API*: `GoogleCalendar(request)` と `GoogleTasks(request)` は、接続済みアカウントに対して境界付きの HTTPS リクエストを実行します。OAuth トークン、カレンダーの予定、タスクのペイロードが `Changed` でブロードキャストされることはありません。
- *自動輝度*: `Get("auto-brightness")` と、`auto-brightness.enabled`、`.source`、`.interval`、`.output:<output>`、`.reset` への `Set`。`.interval` は 1 から 120 までの整数分です。`Changed("auto-brightness", state)` が更新を公開します。最後の書き込みが自動だったとき、ハードウェア輝度の観測には `automatic` が含まれます。
- *インターフェース言語*: `Get("interface")` と `Set("interface.language")`。`Changed("interface")` が更新を公開します。既定は `system` です。

= インストールされるファイル

- `remyad`、`remya-core-update`、`remya` は `$XDG_DATA_HOME/remya/remya_core/` にインストールされ、`~/.local/bin/remya` にシンボリックリンクが張られます。
- 設定は `$XDG_CONFIG_HOME/remya/` 配下（#link("/docs/core/settings-model")[設定モデル] を参照）、アプリスキーマは `$XDG_DATA_HOME/remya/apps/` 配下に配置されます。
- 任意の Google デスクトップ OAuth クライアント認証情報は `$XDG_CONFIG_HOME/remya/shared/google-oauth-client.json`（モード `0600`）に配置されます。リフレッシュトークンと付与されたメタデータはユーザーの Secret Service キーリング（`libsecret`）に保存されます。
- キャッシュ、データ、状態は `$XDG_CACHE_HOME/remya/core/`（`google-avatar-*.png` や `google-calendar/` を含む）、`$XDG_DATA_HOME/remya/core/`（`code-themes/` にダウンロードしたコードテーマを含む）、`$XDG_STATE_HOME/remya/core/` 配下に配置されます。
- 共有のインターフェース言語は、最初の書き込みのあと `$XDG_CONFIG_HOME/remya/shared/interface.toml` に保存されます。
- 自動輝度は `$XDG_CONFIG_HOME/remya/system/` 配下に `auto-brightness.toml` を保存します。カメラ測定は `$XDG_STATE_HOME/remya/core/` 配下に一時的に `auto-brightness-camera.json` を書き、カメラを復元したあとに削除します。

= Hyprland ファイル

Core は `$XDG_CONFIG_HOME/hypr/` 配下の次の文書化されたファイルのみを書き込み、厳格な構文解析に失敗したファイルの変更は拒否します:

- `remya-settings/*.lua`
- `monitors.lua`
- `hyprsunset.conf`
- `hypridle.conf`
- `hyprpaper.conf`

= バックライトコントローラーのオプトイン

生の輝度値 `1` でも視認性を保てることが確認されている内蔵パネルでは、`top.remya.core.service` の環境変数 `REMYA_BACKLIGHT_RAW_ONE` に正規の sysfs コントローラーパス（`readlink -f /sys/class/backlight/<controller>`）を設定してください。その他のコントローラーでは保守的な 1% の生輝度下限が使用されます。

= システムアップデーター

- *パッケージインストール*: `/usr/lib/remya-core/remya-core-update`。
- *ソースインストール*（`sudo python tool/install_system_updater.py`）: `/usr/local/libexec/remya-core-update`、ユーザーごとの polkit ルール付き。

#note[
  Core は、分割前のオールインワン Settings パッケージからの自動移行を行いません。正確なファイルパスについては #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration] を参照してください。
]
