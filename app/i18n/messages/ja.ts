import type { Messages } from "../types";

export const ja: Messages = {
  meta: {
    siteName: "Remy'a Apps",
    titleTemplate: "%s | Remy'a Apps",
    siteDescription: "Linux と Hyprland 向けのデスクトップアプリ。",
    homeTitle: "Remy'a Apps",
    homeDescription: "Linux と Hyprland 向けのデスクトップアプリ。",
    docsTitle: "ドキュメント",
    docsDescription:
      "Remy'a デスクトップアプリケーションのインストール、使用ガイド、リファレンス。",
    privacyTitle: "プライバシーポリシー",
    privacyDescription:
      "Remy'a Apps における Google アカウント情報の取り扱いについて。",
    termsTitle: "利用規約",
    termsDescription:
      "Remy'a Apps ウェブサイトおよびデスクトップアプリの利用規約。",
    notFoundTitle: "ページが見つかりません",
    notFoundDescription: "お探しのページは見つかりませんでした。",
  },
  nav: {
    skipToContent: "本文へスキップ",
    mainAriaLabel: "メイン",
    brandName: "Remy'a Apps",
    apps: "アプリ",
    install: "インストール",
    docs: "ドキュメント",
  },
  footer: {
    tagline: "© Remy'a Apps · Hyprland 向けに制作",
    ariaLabel: "サポートとポリシー",
    privacy: "プライバシーポリシー",
    terms: "利用規約",
    contact: "お問い合わせ",
  },
  theme: {
    legend: "カラーテーマ",
    system: "システムテーマ",
    light: "ライトテーマ",
    dark: "ダークテーマ",
  },
  locale: {
    ariaLabel: "言語",
    menuAriaLabel: "言語を選択",
  },
  stage: {
    Beta: "Beta",
    Dev: "Dev",
    Preview: "プレビュー",
    Release: "リリース",
  },
  copy: {
    button: "コピー",
    copied: "コピーしました",
    failed: "コピーに失敗しました。コマンドを選択してコピーしてください。",
    ariaLabelTemplate: "{label} のコマンドをコピー",
  },
  home: {
    heroBadge: "Material\u00a03 Expressive デザイン、Rust 製エンジン",
    heroTitlePrefix: "揃えよう、",
    heroTitleAccent: "Hyprland 環境。",
    heroSubtitle:
      "ウィンドウ管理は Hyprland に。Remy'a は、ステータスバー、ランチャー、スクリーンキャプチャ、設定アプリを共通のテーマで揃えます。必要なアプリだけをインストールできます。",
    getStarted: "はじめる",
    browseApps: "アプリ一覧を見る",
    previewCaption: "Remy'a Bar、Launcher、Screen Capture",
    appsHeading: "アプリ紹介",
    appsSubtitle:
      "各アプリは単体で動作します。必要なものだけを選んで使い始め、後から追加できます。",
    notReleasedYet: "デザインプレビュー · まだリリースされていません",
    learnMore: "詳しく見る",
    learnMoreAriaTemplate: "{name} の詳細を見る",
    installButton: "インストール",
    installAriaTemplate: "{name} をインストール",
    installHeading: "1 行でインストール。",
    installSubtitleBeforeCode: "",
    installSubtitleAfterCode:
      " などの AUR ヘルパーを使用します。このコマンドには Remy'a Core が含まれています。",
    stepByStepGuide: "ステップバイステップガイド",
    releaseNotesLink: "リリースノート",
    betaInstallLabel: "Bar、Screen Capture、Launcher（ベータ版）",
    latestReleasesHeading: "最新リリース",
    noPublicReleaseYet: "公開リリースはまだありません",
    releaseLabel: "リリース",
    releaseAriaTemplate: "{name} {version} のリリースページ",
    docsAriaTemplate: "{name} のドキュメント",
  },
  apps: {
    core: {
      tagline:
        "すべての Remy'a アプリが必要とする共有バックグラウンドサービス。一度インストールすれば、テーマ、アカウント、環境設定が同期され続けます。",
    },
    bar: {
      tagline:
        "ワークスペース、音楽、システム統計、通知、クイック設定パネルを備えた滑らかな上部・下部バー。",
    },
    "screen-capture": {
      tagline:
        "スクリーンショット、スクロールキャプチャ、マークアップ、トリミング対応の画面録画、カラーピッカーを 1 つのツールに。",
    },
    launcher: {
      tagline:
        "キーボードからアプリ、ファイル、ウェブサイト、ウィンドウを開き、簡単な計算、絵文字検索、クリップボード履歴の貼り付けが行えます。",
    },
    settings: {
      tagline:
        "システム環境設定を 1 か所にまとめ、インストール済みの各 Remy'a アプリの設定へのショートカットも備えています。",
    },
    "screen-locker": {
      tagline:
        "Hyprland 向けの表現豊かなロック画面。初期デザインプレビュー段階であり、まだ画面をロックする機能はありません。",
    },
  },
  docs: {
    brandLabel: "Remy'a Docs",
    hubTitle: "ドキュメント",
    hubSubtitle:
      "Hyprland 向けの Remy'a デスクトップアプリのインストール方法、使い方、活用ガイド。各アプリのガイド、変更履歴、今後の計画も掲載しています。",
    appsHeading: "アプリ",
    uiPreview: "UI プレビュー",
    platformHeading: "プラットフォーム",
    platformSubtitle:
      "各アプリが動作する基盤となる共有バックグラウンドサービスです。アプリを使うために読む必要はありませんが、開発者や内部の仕組みに興味がある方向けに用意しています。",
    docsFor: "対象ドキュメント",
    switchDocumentation: "ドキュメントを切り替え",
    allDocumentationAriaLabel: "すべてのドキュメント",
    collectionNavAriaLabel: "このコレクション内のページ",
    searchButton: "ドキュメントを検索",
    searchDialogAriaLabel: "ドキュメントを検索",
    searchPlaceholder: "すべてのドキュメントを検索…",
    closeSearch: "検索を閉じる",
    noMatches: "一致するページがありません。別の語句をお試しください。",
    breadcrumbAriaLabel: "パンくずリスト",
    breadcrumbDocs: "ドキュメント",
    prevNextAriaLabel: "前後のページ",
    previous: "前へ",
    next: "次へ",
    onThisPage: "このページの内容",
    codeCopy: "コピー",
    codeCopied: "コピー完了",
    codeCopyFailed: "コピー失敗",
    codeCopyAriaTemplate: "{lang} コードをコピー",
    copyPageSource: "ページを Typst でコピー",
    pageSource: "Typst ソース",
    dataTableAriaLabel: "データテーブル",
    tabDefaultTemplate: "タブ {index}",
    translationOutdated: "この翻訳は古くなっている可能性があります。翻訳後に英語版のページが更新されました。",
    translationMissing: "このページはまだ翻訳されていないため、英語で表示しています。",
    readEnglishVersion: "英語版を読む",
  },
  privacy: {
    title: "プライバシーポリシー",
    intro: [
      {
        type: "text",
        value:
          "本ポリシーは、Remy'a Apps ウェブサイトおよび Remy'a デスクトップアプリにおける任意の Google アカウント連携について説明します。",
      },
    ],
    sections: [
      {
        heading: "Google アカウント情報",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Google アカウントの連携は任意です。Remy'a Core はお使いのブラウザーで Google の同意画面を開きます。Core は接続されたアカウントを識別するために Google アカウント識別子を使用し、どのアカウントが接続されているかを表示するためにメールアドレスを使用します。プロフィール画像の同期を有効にした場合、Core は Google プロフィール画像も読み取り、ローカルのアカウント画像として使用するためにお使いのコンピューター上にキャッシュします。",
            },
          ],
        ],
      },
      {
        heading: "Google カレンダー",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Bar 設定でカレンダーを接続すると、Core は ",
            },
            { type: "code", value: "calendar.readonly" },
            {
              type: "text",
              value:
                " を要求します。カレンダー一覧と色を読み取り、カレンダーピッカーの表示や予定リストの色分けを行います。また、予定リストの表示、予定のある日付のマーク、会議および元の予定へのショートカット提供のために、予定のタイトル、日時、場所、説明、会議・イベントリンク、および出欠ステータスを読み取ります。Core は単発の予定だけでなく、繰り返しの予定のインスタンスも読み取ります。",
            },
          ],
          [
            {
              type: "text",
              value:
                "カレンダーへのアクセスは読み取り専用です。予定を作成または編集する場合、Bar はブラウザーで Google カレンダーを開きます。Bar がオフラインで予定リストを表示し、増分更新を行えるよう、Core はカレンダー、予定、および同期トークンをお使いのコンピューター上のアカウント専用ディレクトリにキャッシュします。",
            },
          ],
        ],
      },
      {
        heading: "Google ToDo リスト",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "任意の Google ToDo リスト連携を含むビルドでは、タスク設定から接続する際に ",
            },
            { type: "code", value: "tasks" },
            {
              type: "text",
              value:
                " を要求します。これにより、Bar はタスクリスト、タイトル、メモ、期限、完了ステータスを表示し、作成・編集・完了・移動・削除といったタスクやリストへの変更を同期できます。Bar はオフラインでも作業を続け、接続時に変更を同期できるよう、ローカルのアカウント専用キャッシュ、下書き、保留中の変更を保持します。",
            },
          ],
        ],
      },
      {
        heading: "保存と共有",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "お使いのデスクトップは HTTPS 経由で Google と直接通信します。Core はリフレッシュトークン、アカウント識別子、メールアドレス、および許可された権限をお使いのオペレーティングシステムのキーリングに保存します。Bar は同じコンピューター上の Core から接続ステータスおよび許可した機能を表示するために必要なデータを取得します。Core はリフレッシュトークンをローカルの OAuth サービス内に保持します。",
            },
          ],
          [
            {
              type: "text",
              value:
                "Remy'a Apps は、Google アカウント、カレンダー、または ToDo リストのデータを本ウェブサイトや Remy'a のサーバーに送信しません。また、これらのデータを販売したり、広告目的に使用したり、広告主やデータブローカーと共有したりすることはなく、Google Workspace API のデータを汎用または非パーソナライズされた AI・機械学習モデルの開発、改善、学習に使用することもありません。Google API から受け取った情報の Remy'a Apps における使用は、Limited Use（制限付き使用）の要件を含め、",
            },
            {
              type: "link",
              label: "Google API Services User Data Policy",
              href: "https://developers.google.com/terms/api-services-user-data-policy",
              external: true,
            },
            {
              type: "text",
              value: "に準拠します。",
            },
          ],
        ],
      },
      {
        heading: "データ保護とセキュリティ",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Google ユーザーデータの機密性と完全性を保護するため、以下のセキュリティ手順および技術的安全管理措置を講じています。",
            },
          ],
        ],
        items: [
          {
            lead: "通信の暗号化:",
            parts: [
              {
                type: "text",
                value:
                  " お使いのデスクトップと Google OAuth、OpenID Connect、Calendar、Tasks の各 API 間のすべての通信は、Remy'a Apps のサーバーを経由せず、固定された Google エンドポイントに対して HTTPS/TLS で直接暗号化されます。",
              },
            ],
          },
          {
            lead: "OAuth 認可の保護対策:",
            parts: [
              {
                type: "text",
                value: " デスクトップでのサインインでは、一時的なローカルループバックコールバック（",
              },
              { type: "code", value: "127.0.0.1" },
              { type: "text", value: "）、暗号学的にランダムな " },
              { type: "code", value: "state" },
              { type: "text", value: " パラメーター、PKCE（" },
              { type: "code", value: "S256" },
              { type: "text", value: "）、および OpenID Connect の " },
              { type: "code", value: "nonce" },
              {
                type: "text",
                value:
                  " と ID トークン検証を使用して認可フローを保護しています。",
              },
            ],
          },
          {
            lead: "暗号化された認証情報の保存とトークン処理:",
            parts: [
              {
                type: "text",
                value:
                  " OAuth リフレッシュトークン、アカウント識別子、メールアドレス、および付与されたスコープは、お使いのオペレーティングシステムの暗号化された Secret Service キーリング（",
              },
              { type: "code", value: "libsecret" },
              {
                type: "text",
                value:
                  "）に保存されます。有効期間の短いアクセストークンはメモリ内のみに保持され、認可グラントが置き換えられた場合や接続が解除された場合に消去されます。トークンが設定ファイルに書き込まれたり、API レスポンスや D-Bus シグナルで公開されたり、ログに記録されたりすることはありません。",
              },
            ],
          },
          {
            lead: "ローカルキャッシュの分離とアクセス制御:",
            parts: [
              {
                type: "text",
                value:
                  " カレンダーのスナップショット、プロフィール画像、および ToDo のオフラインキャッシュは、OAuth クライアントおよび Google アカウント識別子ごとに分離された、ユーザー専用のプライベートディレクトリ（パーミッション ",
              },
              { type: "code", value: "0700" },
              {
                type: "text",
                value:
                  "）に保存されます。Remy'a Apps はお客様のデバイス上でローカルに動作し、Google データを保存するバックエンドサーバーを持たないため、Remy'a Apps の開発者や第三者が機密性の高い Google ユーザーデータにアクセスすることはありません。",
              },
            ],
          },
        ],
      },
      {
        heading: "接続の解除とローカルデータの削除",
        paragraphs: [
          [
            { type: "text", value: "" },
            { type: "strong", value: "Bar 設定 → アカウント" },
            { type: "text", value: " で " },
            { type: "strong", value: "接続を解除" },
            {
              type: "text",
              value:
                " を選択すると、共有されている Google 認可が取り消され、キーリングから接続情報が削除されます。Core はストレージへの書き込みが可能な場合にローカルのカレンダーおよびプロフィール画像のキャッシュを消去します。Bar にはローカルのタスクデータや保留中の編集内容が残る場合があります。接続解除時に保留中の変更を破棄するか、Bar を終了した状態で XDG 状態ディレクトリ内の ",
            },
            { type: "code", value: "remya/bar/tasks" },
            {
              type: "text",
              value:
                " からローカルのタスクファイルを削除できます。接続を解除しても、Google 側の予定やタスクは削除されません。",
            },
          ],
          [
            { type: "text", value: "" },
            {
              type: "link",
              label: "Google アカウントの連携設定",
              href: "https://myaccount.google.com/connections",
              external: true,
            },
            {
              type: "text",
              value:
                "からアクセスを取り消すこともできます。ローカルの接続情報やキャッシュを削除するには、Bar の「接続を解除」操作をご利用ください。データの削除に関するサポートや本ポリシーについてのご質問は、お問い合わせください。",
            },
          ],
        ],
      },
      {
        heading: "ウェブサイトとサポート",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "本ウェブサイトにはアカウント機能、解析スクリプト、トラッキング Cookie はありません。お使いのブラウザーはテーマ設定のみをローカルに保存します。ウェブサイトのインフラは、サイトを配信し保護するために IP アドレスなどの通常のリクエスト情報を処理する場合があります。サポート宛てにメールをお送りいただいた場合、お送りいただいた情報はご要望への返信のために使用します。",
            },
          ],
          [
            {
              type: "text",
              value:
                "データの取り扱い方法が変更された場合は、本ポリシーを更新します。機能に新しい Google 権限が必要になった場合、Bar は改めて認可を求めます。",
            },
          ],
          [
            { type: "text", value: "プライバシーに関するご質問は、" },
            {
              type: "link",
              label: "me@remya.top",
              href: "mailto:me@remya.top",
              external: true,
            },
            { type: "text", value: " までご連絡ください。" },
          ],
        ],
      },
    ],
  },
  terms: {
    title: "利用規約",
    intro: [
      {
        type: "text",
        value:
          "本規約は、Remy'a Apps ウェブサイトおよび任意の Google アカウント連携の利用について定めます。",
      },
    ],
    sections: [
      {
        heading: "デスクトップソフトウェア",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "各 Remy'a アプリは、そのアプリに付属するライセンスに基づいて配布されています。ソフトウェアの使用、複製、または改変に関する条件は、各プロジェクトリポジトリ内のライセンスに記載されています。",
            },
          ],
        ],
      },
      {
        heading: "Google アカウント連携",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "アカウント連携は任意です。Google アカウントで何を認可するかを選択でき、Bar 設定からいつでも接続を解除できます。アクセス権限を持つご自身のアカウントおよびデータにのみ連携機能をご使用ください。Google サービスには ",
            },
            {
              type: "link",
              label: "Google 利用規約",
              href: "https://policies.google.com/terms",
              external: true,
            },
            { type: "text", value: " が適用されます。Remy'a Apps における Google アカウント情報の取り扱いについては、" },
            { type: "link", label: "プライバシーポリシー", href: "/privacy" },
            {
              type: "text",
              value: "をご覧ください。",
            },
          ],
        ],
      },
      {
        heading: "提供状況",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "プレビュー機能は変更されたり提供が終了したりする場合があります。Google アカウント連携機能は、Google のサービスおよびお客様が付与した権限に依存します。",
            },
          ],
        ],
      },
      {
        heading: "お問い合わせ",
        paragraphs: [
          [
            { type: "text", value: "本規約に関するご質問は、" },
            {
              type: "link",
              label: "me@remya.top",
              href: "mailto:me@remya.top",
              external: true,
            },
            { type: "text", value: " までお送りください。" },
          ],
        ],
      },
    ],
  },
  notFound: {
    eyebrow: "404",
    title: "ページが見つかりません",
    description: "お探しのページは存在しないか、移動した可能性があります。",
    backHome: "ホームに戻る",
    browseDocs: "ドキュメントを見る",
  },
};
