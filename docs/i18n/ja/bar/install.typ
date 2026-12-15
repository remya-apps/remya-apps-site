#import "/components.typ": *

#title[インストールと更新]

#app-meta("bar")

#note[
  Bar `v0.5.0` には #link("/docs/core")[Remy'a Core] `v0.5.0` が必要です。先に Core をインストールまたは更新してから、Bar をインストールまたは更新してください。NixOS モジュールには Core が含まれています。
]

= インストール

#tabs(
  tab("Arch Linux (AUR)", [
    Core と Bar をビルド済みバイナリパッケージとしてインストールします:
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
    またはソースからビルドします:
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    システムの `flake.nix` の inputs に Bar のリリースを追加し、そのモジュールを `modules` の一覧に追加します。モジュールには対応する Core がすでに含まれているため、Core を自分で追加する必要はありません:
    #nix-install("bar")
    その後、自分のホスト名を使って再ビルドします:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("その他の Linux（リリースアーカイブ）", [
    先に Core をインストールしてから、#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[GitHub Releases] から `remya_bar-0.5.0-linux-x86_64.tar.zst` と `SHA256SUMS` をダウンロードします。ダウンロードを検証して展開し、インストーラーを実行します:
    #archive-install("bar")
  ]),
)

Arch Linux では、NVIDIA GPU で GPU 使用率を表示するには `nvidia-utils` もインストールしてください。AI サブスクリプション使用量リングには `codexbar-cli` をインストールします。どちらも任意です。

= 自動起動

インストール後、グラフィカルセッションにログインするたびに Bar が自動的に起動します。これを無効にして今すぐ Bar を停止するには次を実行します:

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

再度有効にするには次を実行します:

#raw("systemctl --user enable --now top.remya.bar.service", block: true, lang: "fish")

NixOS では、サービスはシステム設定の一部です。Bar の自動起動を止めるには、`configuration.nix`（引数に `lib` を含むもの）に次を追加して再ビルドします:

```nix
systemd.user.services."top.remya.bar".wantedBy = lib.mkForce [ ];
```

= キーボードバインドの設定

キーボードから Bar を操作するには、以下のバインドを Hyprland 設定（`~/.config/hypr/hyprland.lua`）に追加して、キー操作でクイック設定を開いたり音量・輝度ポップアップを表示したりできるようにします。各バインドはどのキーが押されたかを Bar に通知するだけです。

#note[
  これらのバインドは `gdbus` を使いますが、NixOS はデフォルトではインストールしません。先に `configuration.nix` へ `environment.systemPackages = [ pkgs.glib ];` を追加してください。
]

#kbd("Super") + #kbd("A") でクイック設定サイドバーを切り替えます。キーボードのメディアキーや輝度キーで音量と輝度を変更し、Bar のポップアップを表示できます。これらは画面ロック中も動作し、音量と輝度は長押しで連続変化します。また、音量・輝度ポップアップのスライダーをマウスで直接ドラッグすることもできます。

```lua
local barShortcutSignal = 'gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.'

-- Toggle Quick Settings sidebar
hl.bind(
    "SUPER + A",
    hl.dsp.exec_cmd(barShortcutSignal .. 'ToggleSidebar "$HYPRLAND_INSTANCE_SIGNATURE"')
)

-- Volume and brightness keybindings
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeMute "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true }
)
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
```

== 滑らかなパネルアニメーション

通知パネルとクイック設定サイドバーは自身でアニメーションを行います。Hyprland 側のオープンアニメーションが重なって潰れたり跳ねすぎたりしないよう、次のルールを追加してください:

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

音量と輝度の変化幅は #link("/docs/bar/settings")[設定] から変更できます。

= 更新

AUR からインストールした場合は、通常どおり AUR ヘルパーで更新してください。必ず Bar より先に Core を更新してください。

NixOS では、`flake.nix` のリリース URL にあるバージョンを変更して再ビルドします。複数の Remy'a アプリを使う場合は、同じ Core を共有するようまとめて更新してください。
