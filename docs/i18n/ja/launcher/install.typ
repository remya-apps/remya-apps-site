#import "/components.typ": *

#title[インストールと更新]

#app-meta("launcher")

Launcher には #link("/docs/core")[Remy'a Core] `v0.7.0` が必要です。先に Core をインストールまたは更新してから、Launcher を導入してください。NixOS モジュールには Core が含まれています。

= インストール

#tabs(
  tab("Arch Linux (AUR)", [
    Core と Launcher をビルド済みバイナリパッケージとしてインストールします:
    #raw("paru -S remya-core-bin remya-launcher-bin", block: true, lang: "fish")
    またはソースからビルドします:
    #raw("paru -S remya-core remya-launcher", block: true, lang: "fish")
    必要なシステムパッケージと任意のヘルパーをインストールします（`ripgrep` はファイル内容の検索を、`wl-clipboard` は *Copy file* アクションを有効にします）:
    #raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    システムの `flake.nix` の inputs に Launcher のリリースを追加し、そのモジュールを `modules` の一覧に追加します。モジュールには対応する Core がすでに含まれているため、Core を自分で追加する必要はありません:
    #nix-install("launcher")
    その後、自分のホスト名を使って再ビルドします:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    `ripgrep`、`wl-clipboard`、その他のヘルパーはパッケージに含まれます。
  ]),
  tab("その他の Linux（リリースアーカイブ）", [
    先に Core `v0.7.0` をインストールし、#link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub Releases] から `remya_launcher-0.5.0-linux-x86_64.tar.zst` と `SHA256SUMS` をダウンロードして次を実行します:
    #archive-install("launcher")
    システムに `gtk-layer-shell` と `inter-font` がインストールされていること、またファイル内容検索と *Copy file* を使う場合は `ripgrep` と `wl-clipboard` もあることを確認してください。
  ]),
)

= バックグラウンドヘルパーを有効にする

Launcher はバックグラウンドのユーザーサービスを使用して、インストール済みアプリ一覧を最新に保ち、クリップボード履歴を記録し、#link("/docs/launcher/settings")[設定] で *Fast startup* が有効な場合はウィンドウを事前にウォームアップします。インストーラーと NixOS モジュールが自動で有効化します。それ以外の構成では、手動で有効化できます:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= キーボードバインドの設定

*ショートカット* を `remya_launcher --settings shortcuts` で開き、そこでデスクトップショートカットを記録します。Super 単体のタップは、離したときに実行するショートカットとして保存されます。同じバインドを Hyprland（`~/.config/hypr/hyprland.lua`）に手で追加することもできます。#kbd("Super") 単押で Launcher を開閉し、#kbd("Super") + #kbd("V") でクリップボード履歴を開きます:

```lua
local launcher = '"$HOME/.local/bin/remya_launcher"'
local toggle = hl.dsp.exec_cmd(launcher .. " --toggle")

for _, key in ipairs({ "SUPER_L", "SUPER_R" }) do
    hl.unbind("SUPER + " .. key)
    hl.bind(key, toggle, { release = true, description = "Remya: Toggle launcher" })
end

hl.bind("SUPER + V", hl.dsp.exec_cmd(launcher .. " --clipboard"),
    { description = "Remya: Open clipboard history" })
```

#tip[
  NixOS と AUR パッケージでは、Launcher は `PATH` 上にあります。最初の行を `local launcher = "remya_launcher"` に変更してください。
]

Launcher 内での移動ショートカットについては #link("/docs/launcher/search")[検索と起動] ページを参照してください。それらの組み合わせは既定で、同じショートカットのページで変更できます。

= 更新

AUR ヘルパー（例: `paru -Syu`）で更新するか、新しいリリースでアーカイブ手順を繰り返してください。必ず Launcher より先に Core を更新してください。

NixOS では、`flake.nix` のリリース URL にあるバージョンを変更して再ビルドします。複数の Remy'a アプリを使う場合は、同じ Core を共有するようまとめて更新してください。
