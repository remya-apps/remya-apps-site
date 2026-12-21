import type { Messages } from "../types";

export const zhCN: Messages = {
  meta: {
    siteName: "Remy'a Apps",
    titleTemplate: "%s | Remy'a Apps",
    siteDescription: "面向 Linux 与 Hyprland 的桌面应用。",
    homeTitle: "Remy'a Apps",
    homeDescription: "面向 Linux 与 Hyprland 的桌面应用。",
    docsTitle: "文档",
    docsDescription: "Remy'a 桌面应用的安装指南、使用说明与技术参考。",
    privacyTitle: "隐私政策",
    privacyDescription: "了解 Remy'a Apps 如何处理来自您 Google 账号的信息。",
    termsTitle: "服务条款",
    termsDescription: "使用 Remy'a Apps 网站及桌面应用的条款。",
    notFoundTitle: "页面未找到",
    notFoundDescription: "无法找到您请求的页面。",
  },
  nav: {
    skipToContent: "跳到正文",
    mainAriaLabel: "主导航",
    brandName: "Remy'a Apps",
    apps: "应用",
    install: "安装",
    docs: "文档",
  },
  footer: {
    tagline: "© Remy'a Apps · 专为 Hyprland 打造",
    ariaLabel: "支持与政策",
    privacy: "隐私政策",
    terms: "服务条款",
    contact: "联系我们",
  },
  theme: {
    legend: "颜色主题",
    system: "跟随系统",
    light: "浅色主题",
    dark: "深色主题",
  },
  locale: {
    ariaLabel: "语言",
    menuAriaLabel: "选择语言",
  },
  stage: {
    Beta: "Beta",
    Dev: "开发版",
    Preview: "预览版",
    Release: "正式版",
  },
  copy: {
    button: "复制",
    copied: "已复制",
    failed: "复制失败，请选中命令手动复制。",
    ariaLabelTemplate: "复制 {label} 的安装命令",
  },
  home: {
    heroBadge: "Material\u00a03 Expressive 设计，Rust 驱动",
    heroTitlePrefix: "补全你的 ",
    heroTitleAccent: "Hyprland 桌面。",
    heroSubtitle:
      "Hyprland 管理窗口，Remy'a 补上状态栏、启动器、屏幕截图与录制和系统设置。所有应用共享同一套主题，按需安装即可。",
    getStarted: "快速开始",
    browseApps: "浏览应用",
    previewCaption: "Remy'a Bar、Launcher 与 Screen Capture",
    appsHeading: "认识这些应用。",
    appsSubtitle: "每个应用都可独立运行。按需选择，随时再添。",
    notReleasedYet: "设计预览 · 暂未公开发布",
    learnMore: "了解更多",
    learnMoreAriaTemplate: "进一步了解 {name}",
    installButton: "安装",
    installAriaTemplate: "安装 {name}",
    installHeading: "一行命令即可安装。",
    installSubtitleBeforeCode: "使用 AUR 助手（例如 ",
    installSubtitleAfterCode: "）。此命令包含 Remy'a Core。",
    stepByStepGuide: "分步安装指南",
    releaseNotesLink: "发布说明",
    betaInstallLabel: "Bar、Screen Capture 和 Launcher（Beta）",
    latestReleasesHeading: "最新发布",
    noPublicReleaseYet: "暂未公开发布",
    releaseLabel: "发布页",
    releaseAriaTemplate: "{name} {version} 的发布页",
    docsAriaTemplate: "{name} 文档",
  },
  apps: {
    core: {
      tagline:
        "每个 Remy'a 应用所需的共享后台服务。一次安装，即可让主题、账号和偏好设置保持同步。",
    },
    bar: {
      tagline:
        "流畅的顶部或底部状态栏，集成工作区、音乐播放、系统状态、通知以及快捷设置面板。",
    },
    "screen-capture": {
      tagline:
        "集截图、滚动长截图、标注、带裁剪功能的录屏以及取色器于一体的实用工具。",
    },
    launcher: {
      tagline:
        "通过键盘快速启动应用、打开文件、访问网站和切换窗口，还能进行快速计算、查找表情符号以及重用剪贴板历史。",
    },
    settings: {
      tagline:
        "集中管理系统偏好设置，并提供直达已安装的每个 Remy'a 应用设置的入口。",
    },
    "screen-locker": {
      tagline:
        "专为 Hyprland 打造的 Expressive 风格锁屏。目前处于早期设计预览阶段，尚无法锁定屏幕。",
    },
  },
  docs: {
    brandLabel: "Remy'a Docs",
    hubTitle: "文档中心",
    hubSubtitle:
      "了解如何在 Hyprland 上安装、使用并充分发挥 Remy'a 桌面应用的作用。每款应用均配有独立指南、更新日志与发展规划。",
    appsHeading: "应用",
    uiPreview: "界面预览",
    platformHeading: "平台",
    platformSubtitle:
      "供所有应用运行的共享后台服务。日常使用应用无需阅读这部分内容，它主要面向开发者以及想了解底层原理的读者。",
    docsFor: "当前文档",
    switchDocumentation: "切换文档集",
    allDocumentationAriaLabel: "全部文档",
    collectionNavAriaLabel: "本集合中的页面",
    searchButton: "搜索文档",
    searchDialogAriaLabel: "搜索文档",
    searchPlaceholder: "搜索全部文档…",
    closeSearch: "关闭搜索",
    noMatches: "未找到匹配页面，请尝试其他关键词。",
    breadcrumbAriaLabel: "面包屑导航",
    breadcrumbDocs: "文档",
    prevNextAriaLabel: "上一页与下一页",
    previous: "上一页",
    next: "下一页",
    onThisPage: "本页目录",
    codeCopy: "复制",
    codeCopied: "已复制！",
    codeCopyFailed: "复制失败",
    codeCopyAriaTemplate: "复制 {lang} 代码",
    copyPageSource: "复制本页 Typst 原文",
    pageSource: "Typst 原文",
    dataTableAriaLabel: "数据表",
    tabDefaultTemplate: "标签页 {index}",
    translationOutdated: "此译文可能已过时：英文原文在翻译后有更新。",
    translationMissing: "此页面尚未翻译，暂以英文显示。",
    readEnglishVersion: "阅读英文版",
  },
  privacy: {
    title: "隐私政策",
    intro: [
      {
        type: "text",
        value:
          "本政策适用于 Remy'a Apps 网站以及 Remy'a 桌面应用中可选的 Google 账号关联功能。",
      },
    ],
    sections: [
      {
        heading: "Google 账号信息",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "关联 Google 账号为可选项。Remy'a Core 会在您的浏览器中打开 Google 授权确认页面。Core 使用您的 Google 账号标识符来识别已关联的账号，并使用您的电子邮件地址来显示当前关联的账号。如果您启用了头像同步，Core 还会读取您的 Google 个人资料头像并缓存到您的电脑上，用作本地账号头像。",
            },
          ],
        ],
      },
      {
        heading: "Google 日历",
        paragraphs: [
          [
            {
              type: "text",
              value: "当您在 Bar 设置中关联日历时，Core 会请求 ",
            },
            { type: "code", value: "calendar.readonly" },
            {
              type: "text",
              value:
                " 权限。它会读取日历列表和颜色，用于展示日历选择器并为日程着色；同时读取日程标题、日期和时间、地点、描述、会议与日程链接以及您的回复状态，用于显示日程安排、在日期上标记日程并提供前往会议和原始日程的快捷入口。Core 会同时读取重复日程的实例与单个日程。",
            },
          ],
          [
            {
              type: "text",
              value:
                "日历访问权限为只读。要创建或编辑日程，Bar 会在您的浏览器中打开 Google 日历。Core 会将日历、日程和同步令牌缓存在您电脑上的账号专属目录中，以便 Bar 能够离线显示日程并进行增量刷新。",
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
              value: "包含可选 Google Tasks 集成的构建版本在您从 Tasks 设置中关联账号时会请求 ",
            },
            { type: "code", value: "tasks" },
            {
              type: "text",
              value:
                " 权限。这使 Bar 能够显示任务列表、标题、备注、截止日期和完成状态，并同步您对任务与列表所做的更改，包括创建、编辑、完成、移动和删除操作。Bar 会保留本地账号专属缓存、草稿和待同步更改，使您在离线时也能继续操作，并在恢复联网后同步更改。",
            },
          ],
        ],
      },
      {
        heading: "数据存储与共享",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "您的桌面设备通过 HTTPS 直接与 Google 通信。Core 会将刷新令牌、账号标识符、电子邮件地址和已授予的权限保存在操作系统的密钥环中。Bar 从同一台电脑上的 Core 获取连接状态以及显示您已授权功能所需的数据。Core 仅在其本地 OAuth 服务内部保留刷新令牌。",
            },
          ],
          [
            {
              type: "text",
              value:
                "Remy'a Apps 不会将 Google 账号、日历或 Tasks 数据发送到本网站或 Remy'a 服务器。我们不会出售这些数据、将其用于广告用途或与广告商、数据经纪商共享，也不会使用 Google Workspace API 数据来开发、改进或训练通用或非个性化的 AI 或机器学习模型。Remy'a Apps 对从 Google API 接收的信息的使用遵守 ",
            },
            {
              type: "link",
              label: "Google API 服务用户数据政策",
              href: "https://developers.google.com/terms/api-services-user-data-policy",
              external: true,
            },
            {
              type: "text",
              value: "，包括其中的“有限使用”要求。",
            },
          ],
        ],
      },
      {
        heading: "数据保护与安全",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "我们采取了安全措施与技术保障来保护您 Google 用户数据的机密性与完整性：",
            },
          ],
        ],
        items: [
          {
            lead: "传输加密：",
            parts: [
              {
                type: "text",
                value:
                  " 您的桌面与 Google OAuth、OpenID Connect、Calendar 及 Tasks API 之间的所有通信均通过 HTTPS/TLS 直接连接到固定的 Google 端点，不经过 Remy'a Apps 服务器。",
              },
            ],
          },
          {
            lead: "OAuth 授权保护：",
            parts: [
              {
                type: "text",
                value: " 桌面登录使用临时本地回环回调（",
              },
              { type: "code", value: "127.0.0.1" },
              { type: "text", value: "）、密码学随机 " },
              { type: "code", value: "state" },
              { type: "text", value: " 参数、PKCE（" },
              { type: "code", value: "S256" },
              { type: "text", value: "）以及 OpenID Connect " },
              { type: "code", value: "nonce" },
              {
                type: "text",
                value: " 和 ID 令牌校验，以保护授权流程安全。",
              },
            ],
          },
          {
            lead: "加密凭据存储与令牌处理：",
            parts: [
              {
                type: "text",
                value:
                  " OAuth 刷新令牌、账号标识符、电子邮件地址和已授予的范围均存储在操作系统的加密 Secret Service 密钥环（",
              },
              { type: "code", value: "libsecret" },
              {
                type: "text",
                value:
                  "）中。短期访问令牌仅保存在内存中，并在授权被替换或取消关联时立即清除。令牌绝不会写入设置文件、暴露在 API 响应或 D-Bus 信号中，也不会记录到日志里。",
              },
            ],
          },
          {
            lead: "本地缓存隔离与访问控制：",
            parts: [
              {
                type: "text",
                value:
                  " 日历快照、个人头像与 Tasks 的离线缓存存储在仅限当前用户访问的私有目录（权限为 ",
              },
              { type: "code", value: "0700" },
              {
                type: "text",
                value:
                  "）中，并按 OAuth 客户端和 Google 账号标识符进行隔离。由于 Remy'a Apps 仅在您的本地设备上运行，不存在存储您 Google 数据的后端服务器，Remy'a Apps 开发者与任何第三方均无法访问您敏感的 Google 用户数据。",
              },
            ],
          },
        ],
      },
      {
        heading: "取消关联与删除本地数据",
        paragraphs: [
          [
            { type: "text", value: "在 " },
            { type: "strong", value: "Bar 设置 → 账号" },
            { type: "text", value: " 中选择 " },
            { type: "strong", value: "取消关联" },
            {
              type: "text",
              value:
                "，即可撤销共享的 Google 授权并从密钥环中移除该连接。当 Core 拥有存储目录的写入权限时，会自动清除其本地日历和头像缓存。Bar 可能会保留本地 Tasks 数据及待同步编辑；您可以在取消关联时选择放弃待同步更改，或在关闭 Bar 后删除 XDG 状态目录中 ",
            },
            { type: "code", value: "remya/bar/tasks" },
            {
              type: "text",
              value: " 下的本地 Tasks 文件。取消关联不会删除 Google 账号中的日程或任务。",
            },
          ],
          [
            { type: "text", value: "您也可以在 " },
            {
              type: "link",
              label: "Google 账号关联页面",
              href: "https://myaccount.google.com/connections",
              external: true,
            },
            {
              type: "text",
              value:
                " 中撤销访问权限。如需移除本地连接与缓存，请使用 Bar 中的取消关联操作。若您在删除数据方面需要帮助或对本政策有任何疑问，请联系我们。",
            },
          ],
        ],
      },
      {
        heading: "网站与支持",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "本网站不设账号系统，不使用分析脚本，也不使用追踪 Cookie。您的浏览器仅会在本地保存主题偏好。网站基础设施可能会处理常规的请求信息（如 IP 地址），用于提供服务和保护网站安全。当您向支持邮箱发送邮件时，我们会使用您发送的信息来回复您的请求。",
            },
          ],
          [
            {
              type: "text",
              value:
                "当我们的数据处理方式发生变化时，我们会更新本政策。如果某项功能需要新的 Google 权限，Bar 会提示您进行授权。",
            },
          ],
          [
            { type: "text", value: "如有隐私相关问题，请联系 " },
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
    title: "服务条款",
    intro: [
      {
        type: "text",
        value: "本条款适用于 Remy'a Apps 网站及其可选的 Google 账号关联功能。",
      },
    ],
    sections: [
      {
        heading: "桌面软件",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "每款 Remy'a 应用均依据其随附的许可证分发。项目仓库中的许可证文件规定了使用、复制或修改该软件的具体条款。",
            },
          ],
        ],
      },
      {
        heading: "Google 账号关联",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "该关联为可选项。您可以自行决定在 Google 账号中授权的内容，并随时在 Bar 设置中取消关联。请仅对您有权访问的账号和数据使用此关联功能。Google 服务受 ",
            },
            {
              type: "link",
              label: "Google 服务条款",
              href: "https://policies.google.com/terms",
              external: true,
            },
            { type: "text", value: " 约束。请参阅" },
            { type: "link", label: "隐私政策", href: "/privacy" },
            {
              type: "text",
              value: "，了解 Remy'a Apps 如何处理 Google 账号信息。",
            },
          ],
        ],
      },
      {
        heading: "可用性",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "预览功能可能会发生变更或被撤回。Google 账号相关功能取决于 Google 服务状态以及您所授予的权限。",
            },
          ],
        ],
      },
      {
        heading: "联系方式",
        paragraphs: [
          [
            { type: "text", value: "如对本条款有任何疑问，请发送邮件至 " },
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
    title: "页面未找到",
    description: "您访问的页面不存在或已被移动。",
    backHome: "返回首页",
    browseDocs: "浏览文档",
  },
};
