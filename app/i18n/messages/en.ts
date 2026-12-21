import type { Messages } from "../types";

export const en: Messages = {
  meta: {
    siteName: "Remy'a Apps",
    titleTemplate: "%s | Remy'a Apps",
    siteDescription: "Desktop apps for Linux and Hyprland.",
    homeTitle: "Remy'a Apps",
    homeDescription: "Desktop apps for Linux and Hyprland.",
    docsTitle: "Documentation",
    docsDescription:
      "Installation, usage guides and references for Remy'a desktop applications.",
    privacyTitle: "Privacy policy",
    privacyDescription:
      "How Remy’a Apps handles information from your Google account.",
    termsTitle: "Terms of service",
    termsDescription:
      "Terms for using the Remy’a Apps website and desktop apps.",
    notFoundTitle: "Page not found",
    notFoundDescription: "The requested page could not be found.",
  },
  nav: {
    skipToContent: "Skip to content",
    mainAriaLabel: "Main",
    brandName: "Remy'a Apps",
    apps: "Apps",
    install: "Install",
    docs: "Docs",
  },
  footer: {
    tagline: "© Remy'a Apps · Made for Hyprland",
    ariaLabel: "Support and policies",
    privacy: "Privacy policy",
    terms: "Terms of service",
    contact: "Contact",
  },
  theme: {
    legend: "Color theme",
    system: "System theme",
    light: "Light theme",
    dark: "Dark theme",
  },
  locale: {
    ariaLabel: "Language",
    menuAriaLabel: "Select language",
  },
  stage: {
    Beta: "Beta",
    Dev: "Dev",
    Preview: "Preview",
    Release: "Release",
  },
  copy: {
    button: "Copy",
    copied: "Copied",
    failed: "Copy failed. Select the command to copy it.",
    ariaLabelTemplate: "Copy command for {label}",
  },
  home: {
    heroBadge: "Material\u00a03 Expressive, powered by Rust",
    heroTitlePrefix: "The rest of your ",
    heroTitleAccent: "Hyprland desktop.",
    heroSubtitle:
      "Hyprland manages your windows. Remy'a adds a status bar, launcher, screen capture and settings that share one theme. Install only the ones you want.",
    getStarted: "Get started",
    browseApps: "Browse apps",
    previewCaption: "Remy'a Bar, Launcher and Screen Capture",
    appsHeading: "Meet the apps.",
    appsSubtitle:
      "Every app works on its own. Pick the ones you need and add more later.",
    notReleasedYet: "Design preview · not released yet",
    learnMore: "Learn more",
    learnMoreAriaTemplate: "Learn more about {name}",
    installButton: "Install",
    installAriaTemplate: "Install {name}",
    installHeading: "Install in one line.",
    installSubtitleBeforeCode: "Use an AUR helper such as ",
    installSubtitleAfterCode:
      ". This command includes Remy'a Core.",
    stepByStepGuide: "Step-by-step guide",
    releaseNotesLink: "Release notes",
    betaInstallLabel: "Bar, Screen Capture and Launcher (Beta)",
    latestReleasesHeading: "Latest releases",
    noPublicReleaseYet: "No public release yet",
    releaseLabel: "Release",
    releaseAriaTemplate: "Release page for {name} {version}",
    docsAriaTemplate: "{name} docs",
  },
  apps: {
    core: {
      tagline:
        "The shared background service every Remy'a app needs. Install it once and your theme, account and preferences stay in sync.",
    },
    bar: {
      tagline:
        "A fluid top or bottom bar with your workspaces, music, system stats, notifications and a Quick Settings panel.",
    },
    "screen-capture": {
      tagline:
        "Screenshots, scrolling captures, markup, screen recording with trimming, and a color picker in one tool.",
    },
    launcher: {
      tagline:
        "Open apps, files, websites and windows from the keyboard, do quick math, find emoji, and paste anything you copied before.",
    },
    settings: {
      tagline:
        "One place for your system preferences, with a shortcut to the settings of every Remy'a app you install.",
    },
    "screen-locker": {
      tagline:
        "An expressive lock screen for Hyprland. It is an early design preview and cannot lock your screen yet.",
    },
  },
  docs: {
    brandLabel: "Remy'a Docs",
    hubTitle: "Documentation",
    hubSubtitle:
      "Install, use, and get more out of Remy'a desktop apps for Hyprland. Each app has its own guide, with changelogs and plans included.",
    appsHeading: "Apps",
    uiPreview: "UI preview",
    platformHeading: "Platform",
    platformSubtitle:
      "The shared background service the apps run on. You don't need to read this to use the apps; it's for developers and anyone curious about how things work underneath.",
    docsFor: "Docs for",
    switchDocumentation: "Switch documentation",
    allDocumentationAriaLabel: "All documentation",
    collectionNavAriaLabel: "Pages in this collection",
    searchButton: "Search docs",
    searchDialogAriaLabel: "Search documentation",
    searchPlaceholder: "Search all documentation…",
    closeSearch: "Close search",
    noMatches: "No matching pages. Try another term.",
    breadcrumbAriaLabel: "Breadcrumb",
    breadcrumbDocs: "Docs",
    prevNextAriaLabel: "Previous and next pages",
    previous: "Previous",
    next: "Next",
    onThisPage: "On this page",
    codeCopy: "Copy",
    codeCopied: "Copied!",
    codeCopyFailed: "Copy failed",
    codeCopyAriaTemplate: "Copy {lang} code",
    copyPageSource: "Copy page as Typst",
    pageSource: "Typst source",
    dataTableAriaLabel: "Data table",
    tabDefaultTemplate: "Tab {index}",
    translationOutdated: "This translation may be out of date. The English page has changed since it was translated.",
    translationMissing: "This page hasn't been translated yet, so it's shown in English.",
    readEnglishVersion: "Read the English version",
  },
  privacy: {
    title: "Privacy policy",
    intro: [
      {
        type: "text",
        value:
          "This policy covers the Remy'a Apps website and the optional Google account connection in Remy'a desktop apps.",
      },
    ],
    sections: [
      {
        heading: "Google account information",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Connecting a Google account is optional. Remy'a Core opens Google's consent page in your browser. Core uses your Google account identifier to recognize the connected account and your email address to show which account is connected. If you enable profile picture sync, Core also reads your Google profile picture and caches it on your computer for use as your local account picture.",
            },
          ],
        ],
      },
      {
        heading: "Google Calendar",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "When you connect Calendar in Bar Settings, Core requests ",
            },
            { type: "code", value: "calendar.readonly" },
            {
              type: "text",
              value:
                ". It reads the calendar list and colors to show the calendar picker and color-code the agenda. It reads event titles, dates and times, locations, descriptions, meeting and event links, and your response status to show the agenda, mark dates with events, and provide shortcuts to meetings and the original events. Core reads recurring event instances as well as individual events.",
            },
          ],
          [
            {
              type: "text",
              value:
                "Calendar access is read-only. To create or edit events, Bar opens Google Calendar in your browser. Core caches calendars, events and sync tokens in an account-specific directory on your computer so Bar can show the agenda offline and refresh it incrementally.",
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
              value:
                "Builds that include the optional Google Tasks integration request ",
            },
            { type: "code", value: "tasks" },
            {
              type: "text",
              value:
                " when you connect from Tasks settings. This allows Bar to display task lists, titles, notes, due dates and completion status and to sync changes you make to tasks and lists, including creating, editing, completing, moving and deleting them. Bar keeps a local account-specific cache, drafts and pending changes so you can continue to work offline and sync changes when connected.",
            },
          ],
        ],
      },
      {
        heading: "Storage and sharing",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Your desktop communicates directly with Google over HTTPS. Core stores the refresh token, account identifier, email address and granted permissions in your operating system's keyring. Bar gets connection status and the data it needs to display the features you authorize from Core on the same computer. Core keeps the refresh token within its local OAuth service.",
            },
          ],
          [
            {
              type: "text",
              value:
                "Remy'a Apps does not send Google account, Calendar or Tasks data to this website or to Remy'a servers. We do not sell this data, use it for advertising or share it with advertisers or data brokers, and we do not use Google Workspace API data to develop, improve or train generalized or non-personalized AI or machine-learning models. Remy'a Apps' use of information received from Google APIs adheres to the ",
            },
            {
              type: "link",
              label: "Google API Services User Data Policy",
              href: "https://developers.google.com/terms/api-services-user-data-policy",
              external: true,
            },
            {
              type: "text",
              value: ", including its Limited Use requirements.",
            },
          ],
        ],
      },
      {
        heading: "Data protection and security",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Security procedures and technical safeguards are in place to protect the confidentiality and integrity of your Google user data:",
            },
          ],
        ],
        items: [
          {
            lead: "Encryption in transit:",
            parts: [
              {
                type: "text",
                value:
                  " All communication between your desktop and Google OAuth, OpenID Connect, Calendar and Tasks APIs is encrypted using HTTPS/TLS directly to fixed Google endpoints, without passing through Remy'a Apps servers.",
              },
            ],
          },
          {
            lead: "OAuth authorization safeguards:",
            parts: [
              {
                type: "text",
                value: " Desktop sign-in uses a temporary local loopback callback (",
              },
              { type: "code", value: "127.0.0.1" },
              { type: "text", value: "), a cryptographically random " },
              { type: "code", value: "state" },
              { type: "text", value: " parameter, PKCE (" },
              { type: "code", value: "S256" },
              { type: "text", value: ") and OpenID Connect " },
              { type: "code", value: "nonce" },
              {
                type: "text",
                value:
                  " and ID token verification to protect the authorization flow.",
              },
            ],
          },
          {
            lead: "Encrypted credential storage and token handling:",
            parts: [
              {
                type: "text",
                value:
                  " OAuth refresh tokens, account identifiers, email addresses and granted scopes are stored in your operating system's encrypted Secret Service keyring (",
              },
              { type: "code", value: "libsecret" },
              {
                type: "text",
                value:
                  "). Short-lived access tokens are held only in memory and are cleared when an authorization grant is replaced or disconnected. Tokens are never written to settings files, exposed in API responses or D-Bus signals, or recorded in logs.",
              },
            ],
          },
          {
            lead: "Local cache isolation and access control:",
            parts: [
              {
                type: "text",
                value:
                  " Offline caches for Calendar snapshots, profile pictures and Tasks are stored in private, user-only directories (",
              },
              { type: "code", value: "0700" },
              {
                type: "text",
                value:
                  " permissions) separated by OAuth client and Google account identifier. Because Remy'a Apps runs locally on your device with no backend servers storing your Google data, Remy'a Apps developers and third parties have no access to your sensitive Google user data.",
              },
            ],
          },
        ],
      },
      {
        heading: "Disconnecting and deleting local data",
        paragraphs: [
          [
            { type: "text", value: "In " },
            { type: "strong", value: "Bar Settings → Account" },
            { type: "text", value: ", choose " },
            { type: "strong", value: "Disconnect" },
            {
              type: "text",
              value:
                " to revoke the shared Google authorization and remove the connection from your keyring. Core clears its local Calendar and profile picture caches when it can write to their storage. Bar may keep local Tasks data and pending edits. You can discard pending changes when disconnecting, or remove local Tasks files from ",
            },
            { type: "code", value: "remya/bar/tasks" },
            {
              type: "text",
              value:
                " in your XDG state directory while Bar is closed. Disconnecting does not delete events or tasks in Google.",
            },
          ],
          [
            { type: "text", value: "You can also revoke access in your " },
            {
              type: "link",
              label: "Google Account connections",
              href: "https://myaccount.google.com/connections",
              external: true,
            },
            {
              type: "text",
              value:
                ". To remove the local connection and caches, use Bar's Disconnect action. Contact us for help with data deletion or questions about this policy.",
            },
          ],
        ],
      },
      {
        heading: "Website and support",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "The website does not have accounts, analytics scripts or tracking cookies. Your browser stores your theme preference locally. Website infrastructure may process ordinary request details, such as IP addresses, to deliver and protect the site. When you email support, we use the information you send to respond to your request.",
            },
          ],
          [
            {
              type: "text",
              value:
                "We will update this policy when our data practices change. If a feature needs new Google permissions, Bar will ask you to authorize them.",
            },
          ],
          [
            { type: "text", value: "For privacy questions, contact " },
            {
              type: "link",
              label: "me@remya.top",
              href: "mailto:me@remya.top",
              external: true,
            },
            { type: "text", value: "." },
          ],
        ],
      },
    ],
  },
  terms: {
    title: "Terms of service",
    intro: [
      {
        type: "text",
        value:
          "These terms cover the Remy'a Apps website and its optional Google account connection.",
      },
    ],
    sections: [
      {
        heading: "Desktop software",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Each Remy'a app is distributed under the license included with that app. The license in its project repository describes the terms for using, copying or modifying the software.",
            },
          ],
        ],
      },
      {
        heading: "Google account connection",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "The connection is optional. You can choose what to authorize in your Google account and disconnect at any time in Bar Settings. Use the connection only with an account and data you are authorized to access. Google services are subject to ",
            },
            {
              type: "link",
              label: "Google's terms",
              href: "https://policies.google.com/terms",
              external: true,
            },
            { type: "text", value: ". See the " },
            { type: "link", label: "Privacy policy", href: "/privacy" },
            {
              type: "text",
              value:
                " for how Remy'a Apps handles Google account information.",
            },
          ],
        ],
      },
      {
        heading: "Availability",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Preview features may change or be withdrawn. Google account features depend on Google's services and the permissions you grant.",
            },
          ],
        ],
      },
      {
        heading: "Contact",
        paragraphs: [
          [
            { type: "text", value: "Questions about these terms can be sent to " },
            {
              type: "link",
              label: "me@remya.top",
              href: "mailto:me@remya.top",
              external: true,
            },
            { type: "text", value: "." },
          ],
        ],
      },
    ],
  },
  notFound: {
    eyebrow: "404",
    title: "Page not found",
    description: "The page you are looking for does not exist or has moved.",
    backHome: "Back to home",
    browseDocs: "Browse docs",
  },
};
