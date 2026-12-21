import type { Messages } from "../types";

export const zhTW: Messages = {
  meta: {
    siteName: "Remy'a Apps",
    titleTemplate: "%s | Remy'a Apps",
    siteDescription: "專為 Linux 與 Hyprland 打造的桌面應用程式。",
    homeTitle: "Remy'a Apps",
    homeDescription: "專為 Linux 與 Hyprland 打造的桌面應用程式。",
    docsTitle: "說明文件",
    docsDescription:
      "Remy'a 桌面應用程式的安裝指南、使用教學與技術參考。",
    privacyTitle: "隱私權政策",
    privacyDescription:
      "Remy'a Apps 如何處理來自您 Google 帳號的資訊。",
    termsTitle: "服務條款",
    termsDescription:
      "使用 Remy'a Apps 網站與桌面應用程式的服務條款。",
    notFoundTitle: "找不到頁面",
    notFoundDescription: "找不到您要求的頁面。",
  },
  nav: {
    skipToContent: "跳至主要內容",
    mainAriaLabel: "主導覽",
    brandName: "Remy'a Apps",
    apps: "應用程式",
    install: "安裝",
    docs: "說明文件",
  },
  footer: {
    tagline: "© Remy'a Apps · 專為 Hyprland 打造",
    ariaLabel: "支援與政策",
    privacy: "隱私權政策",
    terms: "服務條款",
    contact: "聯絡我們",
  },
  theme: {
    legend: "色彩主題",
    system: "跟隨系統",
    light: "淺色主題",
    dark: "深色主題",
  },
  locale: {
    ariaLabel: "語言",
    menuAriaLabel: "選擇語言",
  },
  stage: {
    Beta: "Beta",
    Dev: "開發版",
    Preview: "預覽版",
    Release: "正式版",
  },
  copy: {
    button: "複製",
    copied: "已複製",
    failed: "複製失敗。請手動選取指令並複製。",
    ariaLabelTemplate: "複製 {label} 的安裝指令",
  },
  home: {
    heroBadge: "Material\u00a03 Expressive 設計，Rust 驅動",
    heroTitlePrefix: "補齊您的 ",
    heroTitleAccent: "Hyprland 桌面。",
    heroSubtitle:
      "Hyprland 管理視窗，Remy'a 補上狀態列、啟動器、螢幕擷取與設定中心。所有應用程式共用同一套主題，只需安裝您需要的項目。",
    getStarted: "開始使用",
    browseApps: "瀏覽應用程式",
    previewCaption: "Remy'a Bar、Launcher 與 Screen Capture",
    appsHeading: "認識各款應用程式。",
    appsSubtitle:
      "每個應用程式都能獨立運作。先挑選您需要的，之後隨時再加入更多。",
    notReleasedYet: "設計預覽 · 尚未發布",
    learnMore: "深入了解",
    learnMoreAriaTemplate: "深入了解 {name}",
    installButton: "安裝",
    installAriaTemplate: "安裝 {name}",
    installHeading: "一行指令完成安裝。",
    installSubtitleBeforeCode: "使用如 ",
    installSubtitleAfterCode: " 等 AUR 輔助工具。此指令包含 Remy'a Core。",
    stepByStepGuide: "逐步安裝指南",
    releaseNotesLink: "版本說明",
    betaInstallLabel: "Bar、Screen Capture 與 Launcher（Beta）",
    latestReleasesHeading: "最新版本",
    noPublicReleaseYet: "尚未公開發布",
    releaseLabel: "發布頁",
    releaseAriaTemplate: "{name} {version} 的發布頁",
    docsAriaTemplate: "{name} 說明文件",
  },
  apps: {
    core: {
      tagline:
        "每個 Remy'a 應用程式都需要的共用背景服務。只需安裝一次，您的主題、帳號與偏好設定即可保持同步。",
    },
    bar: {
      tagline:
        "流暢的頂部或底部狀態列，整合工作區、媒體播放、系統狀態、通知中心與快速設定面板。",
    },
    "screen-capture": {
      tagline:
        "集螢幕截圖、捲動截圖、標註編輯、螢幕錄影剪輯與螢幕取色器於一身的工具。",
    },
    launcher: {
      tagline:
        "透過鍵盤快速開啟應用程式、檔案、網站與視窗，進行即時計算、搜尋 Emoji，並貼上您先前複製過的內容。",
    },
    settings: {
      tagline:
        "集中管理系統偏好設定，並可一鍵前往您已安裝的每個 Remy'a 應用程式設定頁面。",
    },
    "screen-locker": {
      tagline:
        "專為 Hyprland 設計的表現力鎖定畫面。目前仍處於早期設計預覽階段，尚無法用於鎖定螢幕。",
    },
  },
  docs: {
    brandLabel: "Remy'a 說明文件",
    hubTitle: "說明文件",
    hubSubtitle:
      "在 Hyprland 上安裝、使用並充分發揮 Remy'a 桌面應用程式的各項功能。每個應用程式都有獨立的使用指南，並包含更新日誌與開發計畫。",
    appsHeading: "應用程式",
    uiPreview: "介面預覽",
    platformHeading: "平台核心",
    platformSubtitle:
      "各應用程式所依賴的共用背景服務。日常使用應用程式時無需閱讀此部分；這裡主要提供給開發者或想了解底層運作方式的使用者。",
    docsFor: "文件目錄",
    switchDocumentation: "切換文件集",
    allDocumentationAriaLabel: "所有說明文件",
    collectionNavAriaLabel: "此文件集的頁面",
    searchButton: "搜尋文件",
    searchDialogAriaLabel: "搜尋說明文件",
    searchPlaceholder: "搜尋所有說明文件…",
    closeSearch: "關閉搜尋",
    noMatches: "找不到符合的頁面，請嘗試其他關鍵字。",
    breadcrumbAriaLabel: "導覽路徑",
    breadcrumbDocs: "說明文件",
    prevNextAriaLabel: "上一頁與下一頁",
    previous: "上一頁",
    next: "下一頁",
    onThisPage: "本頁目錄",
    codeCopy: "複製",
    codeCopied: "已複製！",
    codeCopyFailed: "複製失敗",
    codeCopyAriaTemplate: "複製 {lang} 程式碼",
    copyPageSource: "複製本頁 Typst 原文",
    pageSource: "Typst 原文",
    dataTableAriaLabel: "資料表格",
    tabDefaultTemplate: "分頁 {index}",
    translationOutdated: "此譯文可能已過時：英文原文在翻譯後有更新。",
    translationMissing: "此頁面尚未翻譯，暫以英文顯示。",
    readEnglishVersion: "閱讀英文版",
  },
  privacy: {
    title: "隱私權政策",
    intro: [
      {
        type: "text",
        value:
          "本政策涵蓋 Remy'a Apps 網站以及 Remy'a 桌面應用程式中選用的 Google 帳號連線功能。",
      },
    ],
    sections: [
      {
        heading: "Google 帳號資訊",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "連結 Google 帳號為完全選用功能。Remy'a Core 會在您的瀏覽器中開啟 Google 授權同意頁面。Core 會使用您的 Google 帳號識別碼來辨識已連結的帳號，並使用您的電子郵件地址來顯示目前連線的是哪個帳號。如果您啟用個人頭像同步功能，Core 也會讀取您的 Google 個人頭像並快取於您的電腦中，作為本機帳號頭像使用。",
            },
          ],
        ],
      },
      {
        heading: "Google 日曆",
        paragraphs: [
          [
            {
              type: "text",
              value: "當您在 Bar 設定中連結日曆時，Core 會請求 ",
            },
            { type: "code", value: "calendar.readonly" },
            {
              type: "text",
              value:
                " 權限。Core 會讀取日曆清單與顏色以顯示日曆選擇器，並為議程中的活動標示對應色彩；同時讀取活動標題、日期與時間、地點、說明、會議與活動連結以及您的回覆狀態，以呈現議程、在日曆中標記有活動的日期，並提供前往會議或原始活動的捷徑。Core 會一併讀取週期性重複活動的實例與單次活動。",
            },
          ],
          [
            {
              type: "text",
              value:
                "日曆存取僅限唯讀。若要建立或編輯活動，Bar 會在瀏覽器中開啟 Google 日曆。Core 會將日曆、活動與同步權杖快取於您電腦中依帳號隔離的目錄內，使 Bar 能在離線時顯示議程，並在連線時進行漸進式更新。",
            },
          ],
        ],
      },
      {
        heading: "Google Tasks",
        paragraphs: [
          [
            {
              type: "text",
              value: "包含選用 Google Tasks 整合功能的版本，在您於 Tasks 設定中進行連線時會請求 ",
            },
            { type: "code", value: "tasks" },
            {
              type: "text",
              value:
                " 權限。這讓 Bar 能夠顯示待辦清單、工作標題、備註、到期日與完成狀態，並同步您對工作與清單所做的變更，包括建立、編輯、標記完成、移動與刪除。Bar 會保留一份依帳號隔離的本機快取、草稿與待同步變更，讓您在離線時也能繼續處理工作，並在連線恢復後同步變更。",
            },
          ],
        ],
      },
      {
        heading: "資料儲存與分享",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "您的桌面環境會透過 HTTPS 直接與 Google 通訊。Core 會將更新權杖（refresh token）、帳號識別碼、電子郵件地址以及已授予的權限儲存在您作業系統的金鑰圈中。Bar 會從同一台電腦上的 Core 取得連線狀態，以及顯示您所授權功能所需的資料。Core 僅會在其本機 OAuth 服務內保留更新權杖。",
            },
          ],
          [
            {
              type: "text",
              value:
                "Remy'a Apps 不會將 Google 帳號、日曆或 Tasks 資料傳送至本網站或 Remy'a 伺服器。我們不會販售這些資料、將其用於廣告用途，或與廣告商或資料仲介商分享；我們也不會使用 Google Workspace API 資料來開發、改進或訓練通用或非個人化的 AI 或機器學習模型。Remy'a Apps 對從 Google API 接收之資訊的使用，均遵循 ",
            },
            {
              type: "link",
              label: "Google API 服務使用者資料政策",
              href: "https://developers.google.com/terms/api-services-user-data-policy",
              external: true,
            },
            {
              type: "text",
              value: "，包含其中的「有限使用」（Limited Use）要求。",
            },
          ],
        ],
      },
      {
        heading: "資料保護與安全性",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "我們已實作下列安全程序與技術防護措施，以保護您 Google 使用者資料的機密性與完整性：",
            },
          ],
        ],
        items: [
          {
            lead: "傳輸加密：",
            parts: [
              {
                type: "text",
                value:
                  " 您的桌面裝置與 Google OAuth、OpenID Connect、Calendar 及 Tasks API 之間的所有通訊，皆透過 HTTPS/TLS 直接與固定的 Google 端點進行加密傳輸，不會經過 Remy'a Apps 伺服器。",
              },
            ],
          },
          {
            lead: "OAuth 授權防護：",
            parts: [
              {
                type: "text",
                value: " 桌面登入流程使用暫時性的本機迴路回呼位址（",
              },
              { type: "code", value: "127.0.0.1" },
              { type: "text", value: "）、密碼學隨機的 " },
              { type: "code", value: "state" },
              { type: "text", value: " 參數、PKCE（" },
              { type: "code", value: "S256" },
              { type: "text", value: "）以及 OpenID Connect " },
              { type: "code", value: "nonce" },
              {
                type: "text",
                value: " 與 ID 權杖驗證，以確保授權流程安全無虞。",
              },
            ],
          },
          {
            lead: "加密憑證儲存與權杖處理：",
            parts: [
              {
                type: "text",
                value:
                  " OAuth 更新權杖、帳號識別碼、電子郵件地址與已授權範圍皆儲存在作業系統加密的 Secret Service 金鑰圈（",
              },
              { type: "code", value: "libsecret" },
              {
                type: "text",
                value:
                  "）中。短期存取權杖僅保留於記憶體內，並會在授權被取代或中斷連線時清除。權杖絕對不會寫入設定檔、揭露於 API 回應或 D-Bus 訊號中，亦不會記錄在日誌內。",
              },
            ],
          },
          {
            lead: "本機快取隔離與存取控制：",
            parts: [
              {
                type: "text",
                value:
                  " 日曆快照、個人頭像與 Tasks 的離線快取均儲存在僅限目前使用者存取的私密目錄（",
              },
              { type: "code", value: "0700" },
              {
                type: "text",
                value:
                  " 權限）中，並依 OAuth 用戶端與 Google 帳號識別碼分別隔離。由於 Remy'a Apps 完全在您的裝置本機執行，沒有儲存您 Google 資料的後端伺服器，因此 Remy'a Apps 開發者與第三方均無法存取您的敏感 Google 使用者資料。",
              },
            ],
          },
        ],
      },
      {
        heading: "中斷連線與刪除本機資料",
        paragraphs: [
          [
            { type: "text", value: "在「" },
            { type: "strong", value: "Bar 設定 → 帳號" },
            { type: "text", value: "」中選擇「" },
            { type: "strong", value: "中斷連線" },
            {
              type: "text",
              value:
                "」，即可撤銷共用的 Google 授權並從金鑰圈移除該連線。Core 會在可寫入儲存位置時清除其本機日曆與個人頭像快取。Bar 可能會保留本機 Tasks 資料與待同步編輯；您可以於中斷連線時選擇捨棄待同步變更，或在 Bar 關閉時從 XDG 狀態目錄中的 ",
            },
            { type: "code", value: "remya/bar/tasks" },
            {
              type: "text",
              value:
                " 移除本機 Tasks 檔案。中斷連線不會刪除您在 Google 帳號中的活動或工作。",
            },
          ],
          [
            { type: "text", value: "您也可以前往您的 " },
            {
              type: "link",
              label: "Google 帳號連結頁面",
              href: "https://myaccount.google.com/connections",
              external: true,
            },
            {
              type: "text",
              value:
                " 撤銷存取權。若要移除本機連線與快取，請使用 Bar 的中斷連線功能。若需要資料刪除協助或對本政策有任何疑問，歡迎與我們聯繫。",
            },
          ],
        ],
      },
      {
        heading: "網站與支援",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "本網站不設帳號系統，也不使用分析指令碼或追蹤型 Cookie。您的瀏覽器僅會在本機儲存您的主題偏好設定。網站基礎架構可能會處理一般請求資訊（例如 IP 位址），以提供並保護本網站的正常運作。當您寄送電子郵件至支援信箱時，我們僅會使用您提供的資訊來回覆您的請求。",
            },
          ],
          [
            {
              type: "text",
              value:
                "當我們的資料處理方式有所變更時，我們會更新本政策。若某項功能需要額外的 Google 權限，Bar 會先徵詢您的授權同意。",
            },
          ],
          [
            { type: "text", value: "如有隱私權相關問題，請聯絡 " },
            {
              type: "link",
              label: "me@remya.top",
              href: "mailto:me@remya.top",
              external: true,
            },
            { type: "text", value: "。" },
          ],
        ],
      },
    ],
  },
  terms: {
    title: "服務條款",
    intro: [
      {
        type: "text",
        value:
          "本條款規範 Remy'a Apps 網站及其選用的 Google 帳號連線功能。",
      },
    ],
    sections: [
      {
        heading: "桌面軟體",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "每款 Remy'a 應用程式均依其隨附之授權條款發行。各專案儲存庫中的授權檔案載明了使用、複製或修改該軟體的具體條款。",
            },
          ],
        ],
      },
      {
        heading: "Google 帳號連線",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "帳號連線為選用功能。您可以自行決定要在 Google 帳號中授權哪些項目，並可隨時在 Bar 設定中中斷連線。請僅對您有權存取的帳號與資料使用此連線功能。Google 服務受 ",
            },
            {
              type: "link",
              label: "Google 服務條款",
              href: "https://policies.google.com/terms",
              external: true,
            },
            { type: "text", value: " 規範。有關 Remy'a Apps 如何處理 Google 帳號資訊，請參閱" },
            { type: "link", label: "隱私權政策", href: "/privacy" },
            { type: "text", value: "。" },
          ],
        ],
      },
      {
        heading: "服務可用性",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "預覽版功能可能會隨時變更或移除。Google 帳號相關功能的運作取決於 Google 的服務狀態及您所授予的權限。",
            },
          ],
        ],
      },
      {
        heading: "聯絡方式",
        paragraphs: [
          [
            { type: "text", value: "若對本服務條款有任何疑問，請寄信至 " },
            {
              type: "link",
              label: "me@remya.top",
              href: "mailto:me@remya.top",
              external: true,
            },
            { type: "text", value: "。" },
          ],
        ],
      },
    ],
  },
  notFound: {
    eyebrow: "404",
    title: "找不到頁面",
    description: "您要尋找的頁面不存在或已被移動。",
    backHome: "返回首頁",
    browseDocs: "瀏覽說明文件",
  },
};
