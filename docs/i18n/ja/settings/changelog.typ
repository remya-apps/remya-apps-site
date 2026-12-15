#import "/components.typ": *

#title[変更履歴]

= v0.1.0-dev.20261214.0 #release-date("2026-12-14") #badge("dev", "Dev")

- Colors and themes の、ライトとダークの共有コードテーマ。Remy'a アプリは構文強調表示に同じ選択を使います。
- 保存済み設定がシステムと食い違うとき、通知はより簡潔になり、操作は並んで配置されます。
- Core `v0.5.0` が必要です。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[GitHub のリリース]

= v0.1.0-dev.20261204.0 #release-date("2026-12-05") #badge("dev", "Dev")

- USB セキュリティキーのパスキー、単一アプリケーションのキオスクページ、共有のフォント・時刻・日付の環境設定。
- 検索結果と、現在のカテゴリ内のページのキーボード操作。
- サウンドデバイスにプロファイルとポートを表示します。AppImage の更新はバージョンパターンに従い、プレリリースを含められ、匿名リクエストが制限されているときは GitHub CLI のサインインを使えます。
- ディスプレイ設定は、配置、輝度と色、スケールとレイアウト、高度な色にグループ化されました。ロック画面のタイミングは Power から削除されました。
- Core `v0.4.0` が必要です。#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[GitHub のリリース]

= v0.1.0-dev.20261126.0 #release-date("2026-11-26") #badge("dev", "Dev")

- `remya_ui` を使用し、設定ページ全体で Material Design 3 Expressive のセグメントボタンとオプションリストを統一しました。
- カメラプレビューの依存関係を Remy'a Core と同期し、NixOS デバッグ環境（`shell.nix`）を追加しました。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[GitHub のリリース]

= v0.1.0-dev.20261118.0 #release-date("2026-11-18")

- 共有 Material テーマとプロフィール画像の編集に対応し、Bar と同期するようにしました。
- *Bluetooth & devices* 配下でタッチスクリーンがどのディスプレイを制御するか選択できるようになりました。
- 各ディスクボリュームが暗号化されているかを確認できるようになりました（読み取り専用）。
- ライブシステム値の更新の信頼性を高め、設定リストの読み込み失敗時の復旧と、アプリアイコンの表示が遅い際のリトライを追加しました。
- #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[GitHub のリリース]

= v0.1.0-dev.20261114.0 #release-date("2026-11-14")

- #link("/docs/core")[Remy'a Core] `0.1.0` 上に再構築: Settings はインストール済みの Remy'a アプリを一覧表示する軽量なウィンドウになりました。（#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[リリース]）

= v0.1.0-dev.20261113.0 #release-date("2026-11-13")

- プリンター管理、Hyprland のウィンドウルールとセッション変数、画面上インジケーターの配置、Launcher のクリップボード設定を追加。（#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[リリース]）

= v0.1.0-dev.20261111.0 #release-date("2026-11-11")

- AI ページの再設計、外観と言語コントロールの拡充、より安全なテーマパックのインストール。（#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[リリース]）

= v0.1.0-dev.20261109.0 #release-date("2026-11-09")

- Arch Linux と Hyprland 向けの初の開発プレビュー。ディスプレイ、背景、電源、入力、テーマ、マルチタスクの各コントロールを搭載。（#link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[リリース]）
