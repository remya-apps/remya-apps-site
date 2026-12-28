#import "/components.typ": *

#title[変更履歴]

= v0.5.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Launcher、クリップボード履歴、文字を開くグローバルショートカットは設定で変更できます。Super 単体のタップは、離したときに実行するショートカットとして記録されます。Launcher 自身はそれらのバインドをインストールしません。
- Launcher 内で使うショートカットは、変更、消去、リセットできます。以前の組み合わせが既定のままです。#kbd("Alt") + #kbd("1")–#kbd("9")、スコープのプレフィックス、#kbd("Right") の補完、ウェブエンジンの #kbd("Tab") は固定のままです。
- インターフェースは共有の Remy'a の言語に従います。Language ページはその共有の選択を書き込むため、すべての Remy'a アプリに適用されます。
- ロシア語とウクライナ語のクリップボード上限のヒントは、1 や 21 のような件数で正しい複数形を使います。
- Remy'a Core `v0.7.0` が必要です。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub のリリースノート]

= v0.4.0 #release-date("2026-12-22") #badge("beta", "Beta")

- 電卓は、括弧、月名、`3 days ago` や `in 2 weeks` のような表現、中国語の形式を含む、グループ化した日付と自然言語の日付を受け付けます。クエリが明らかに日付計算のとき、同じ読み取りは All にも表示されます。
- 不足または古い為替レートは、セッションごとに一度更新されます。通貨の結果は旗を表示し、丸めた金額のあとに `approx.` を付け、レートと ECB の日付を 2 行で並べます。更新に失敗しても Refresh は使えます。
- #kbd("Ctrl") + 数字キーでスコープを切り替えても、現在のクエリは残ります。
- 記号は日常の名前と LaTeX コマンドで見つかります。たとえば ∈ なら `in`、`belong to`、`\in` です。正確な記号名は、その単語を含むだけの絵文字より上に来ます。
- Remy'a Core `v0.6.0` が必要です。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[GitHub のリリースノート]

= v0.3.0 #release-date("2026-12-16") #badge("beta", "Beta")

- 日付の計算: 期間の加算または減算、2 つの日付の比較、時刻のタイムゾーン変換。
- 計算の種類（Math、Units、Currency、Date、Bits）をピン留めすると、次の入力はその種類のままになります。ピン留めした履歴の項目は、Launcher を閉じて再び開いたあともピン留めされたままです。
- ファイル結果は共有の Material ファイルアイコンを使います。プレビューには SVG とラスター画像が含まれます。
- Remy'a Core `v0.5.0` が必要です。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[GitHub のリリースノート]

= v0.2.0 #release-date("2026-12-05") #badge("beta", "Beta")

- アプリケーション、ファイル、ブックマーク、ブラウザー履歴が 1 つの順位付けを共有するため、*All* では最も関連性の高い結果が最初に表示されます。
- 結果を右クリックすると、そのアクションが開きます。
- 結果の種類ごとに独自の字形があります。
- 記号は、生成された絵文字カタログとその検索を共有します。
- 文字、または電卓の答えをコピーすると、クリップボードサービスがそのコピーを保存したときに Launcher が閉じます。
- Remy'a Core `v0.4.0` が必要です。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[GitHub のリリースノート]

= v0.1.1 #release-date("2026-11-27") #badge("beta", "Beta")

- 常駐モードでは、Launcher を再度開いた直後の最初の #kbd("Esc")、#kbd("Enter")、またはその他のキーが失われなくなりました。
- 引き続き Remy'a Core `v0.3.0` を対象にビルドされています。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[GitHub のリリースノート]

= v0.1.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Remy'a Core `v0.3.0` を基盤として構築された初の Beta リリース。
- 設定の *Startup mode* で制御できる、設定可能な常駐起動（`--background` および `top.remya.launcher.gui.service`）。
- 統一された *All*、*Emoji*、*Symbols* フィルターを備えた直接起動の Chars エントリポイント（`remya_launcher --characters` および #kbd("Ctrl") + #kbd("8")）。
- 電卓での化学計算: モル質量と濃度の換算。
- スコープショートカットとナビゲーションの統一（All は #kbd("Ctrl") + #kbd("1")、Apps は #kbd("Ctrl") + #kbd("2")、Chars は #kbd("Ctrl") + #kbd("8")、ファイルパスと URL 補完は #kbd("Right")、Web 検索エンジンの巡回は #kbd("Tab")）。
- セッションをまたいで保持される Web 履歴のファビコン。
- Files と Web 設定における統一された Material Design 3 Expressive 選択コントロール。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[GitHub のリリースノート]

= v0.1.0-dev.20261118.0 #release-date("2026-11-18") #badge("dev", "Dev")

- 初のバージョン付き開発リリース。
- All & Apps 検索および Windows スイッチャー。
- Files: 名前と内容の検索、プレビュー、アクション。
- Web: オプトインのブラウザープロファイルと検索エンジンキーワード。
- 電卓、オフラインの Emoji 18 & Symbols、クリップボード履歴。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[GitHub のリリースノート]
