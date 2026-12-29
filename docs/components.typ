// Shared components used by every Remy'a Docs page.
// Content stays semantic in HTML. PDF has a legible fallback.

#let _apps-data = json("/apps.json")
#let _locale = sys.inputs.at("locale", default: "en")
#let _prefix = if _locale == "en" { "" } else { "/" + _locale }

#let _i18n = (
  en: (
    note: "Note",
    tip: "Tip",
    warning: "Warning",
    stages: (Beta: "Beta", Dev: "Dev", Preview: "Preview", Release: "Release"),
    uiPreview: "UI preview · No public release yet",
    requiresCore: "Requires Core ",
    license: "License",
    archAur: "Arch AUR",
    downloadArchive: "Download archive (.tar.zst)",
    releaseNotes: "Release notes",
    githubRepo: "GitHub repository",
    issueTracker: "Issue tracker",
    privatePreview: "Private development preview — public source repository, AUR recipes, and release archives are pending.",
    metaAria: "Release and download information",
    tableApp: "App",
    tableStage: "Stage",
    tableLatestVersion: "Latest version",
    tableArchAur: "Arch AUR",
    tableDirectDownload: "Direct download",
    previewOnly: "Preview only",
    pending: "Pending",
    noReleaseYet: "No release yet",
  ),
  "zh-CN": (
    note: "注意",
    tip: "提示",
    warning: "警告",
    stages: (Beta: "Beta", Dev: "开发版", Preview: "预览版", Release: "正式版"),
    uiPreview: "界面预览 · 暂未公开发布",
    requiresCore: "需要 Core ",
    license: "许可证",
    archAur: "Arch AUR",
    downloadArchive: "下载归档 (.tar.zst)",
    releaseNotes: "发布说明",
    githubRepo: "GitHub 仓库",
    issueTracker: "问题追踪",
    privatePreview: "内部开发预览 — 公开源码仓库、AUR 包配方和发布归档尚待推出。",
    metaAria: "发布与下载信息",
    tableApp: "应用",
    tableStage: "阶段",
    tableLatestVersion: "最新版本",
    tableArchAur: "Arch AUR",
    tableDirectDownload: "直接下载",
    previewOnly: "仅预览",
    pending: "待定",
    noReleaseYet: "暂未发布",
  ),
  "zh-TW": (
    note: "注意",
    tip: "提示",
    warning: "警告",
    stages: (Beta: "Beta", Dev: "開發版", Preview: "預覽版", Release: "正式版"),
    uiPreview: "介面預覽 · 尚未公開發布",
    requiresCore: "需要 Core ",
    license: "授權條款",
    archAur: "Arch AUR",
    downloadArchive: "下載封存檔 (.tar.zst)",
    releaseNotes: "版本說明",
    githubRepo: "GitHub 儲存庫",
    issueTracker: "問題追蹤",
    privatePreview: "內部開發預覽 — 公開原始碼儲存庫、AUR 套件配方與發布封存檔尚待推出。",
    metaAria: "發布與下載資訊",
    tableApp: "應用程式",
    tableStage: "階段",
    tableLatestVersion: "最新版本",
    tableArchAur: "Arch AUR",
    tableDirectDownload: "直接下載",
    previewOnly: "僅預覽",
    pending: "待定",
    noReleaseYet: "尚未發布",
  ),
  ru: (
    note: "Примечание",
    tip: "Совет",
    warning: "Предупреждение",
    stages: (Beta: "Бета", Dev: "В разработке", Preview: "Превью", Release: "Релиз"),
    uiPreview: "Превью интерфейса · Публичного релиза ещё нет",
    requiresCore: "Требуется Core ",
    license: "Лицензия",
    archAur: "Arch AUR",
    downloadArchive: "Скачать архив (.tar.zst)",
    releaseNotes: "Примечания к релизу",
    githubRepo: "Репозиторий GitHub",
    issueTracker: "Трекер ошибок",
    privatePreview: "Закрытое превью разработки — публичный репозиторий, рецепты AUR и архивы релизов появятся позже.",
    metaAria: "Информация о релизе и загрузке",
    tableApp: "Приложение",
    tableStage: "Стадия",
    tableLatestVersion: "Последняя версия",
    tableArchAur: "Arch AUR",
    tableDirectDownload: "Прямая загрузка",
    previewOnly: "Только превью",
    pending: "Ожидается",
    noReleaseYet: "Релиза ещё нет",
  ),
  de: (
    note: "Hinweis",
    tip: "Tipp",
    warning: "Warnung",
    stages: (Beta: "Beta", Dev: "Dev", Preview: "Vorschau", Release: "Release"),
    uiPreview: "UI-Vorschau · Noch keine öffentliche Version",
    requiresCore: "Erfordert Core ",
    license: "Lizenz",
    archAur: "Arch AUR",
    downloadArchive: "Archiv herunterladen (.tar.zst)",
    releaseNotes: "Versionshinweise",
    githubRepo: "GitHub-Repository",
    issueTracker: "Issue-Tracker",
    privatePreview: "Interne Entwicklungsvorschau — öffentliches Repository, AUR-Pakete und Release-Archive folgen.",
    metaAria: "Release- und Download-Informationen",
    tableApp: "App",
    tableStage: "Phase",
    tableLatestVersion: "Neueste Version",
    tableArchAur: "Arch AUR",
    tableDirectDownload: "Direktdownload",
    previewOnly: "Nur Vorschau",
    pending: "Ausstehend",
    noReleaseYet: "Noch kein Release",
  ),
  es: (
    note: "Nota",
    tip: "Consejo",
    warning: "Advertencia",
    stages: (Beta: "Beta", Dev: "Dev", Preview: "Vista previa", Release: "Versión"),
    uiPreview: "Vista previa de UI · Sin lanzamiento público aún",
    requiresCore: "Requiere Core ",
    license: "Licencia",
    archAur: "Arch AUR",
    downloadArchive: "Descargar archivo (.tar.zst)",
    releaseNotes: "Notas de lanzamiento",
    githubRepo: "Repositorio de GitHub",
    issueTracker: "Seguimiento de incidencias",
    privatePreview: "Vista previa privada de desarrollo — el repositorio público, las recetas de AUR y los archivos de lanzamiento están pendientes.",
    metaAria: "Información de lanzamiento y descarga",
    tableApp: "Aplicación",
    tableStage: "Etapa",
    tableLatestVersion: "Última versión",
    tableArchAur: "Arch AUR",
    tableDirectDownload: "Descarga directa",
    previewOnly: "Solo vista previa",
    pending: "Pendiente",
    noReleaseYet: "Sin lanzamiento aún",
  ),
  ja: (
    note: "注記",
    tip: "ヒント",
    warning: "警告",
    stages: (Beta: "Beta", Dev: "Dev", Preview: "プレビュー", Release: "リリース"),
    uiPreview: "UI プレビュー · 公開リリースはまだありません",
    requiresCore: "Core が必要: ",
    license: "ライセンス",
    archAur: "Arch AUR",
    downloadArchive: "アーカイブをダウンロード (.tar.zst)",
    releaseNotes: "リリースノート",
    githubRepo: "GitHub リポジトリ",
    issueTracker: "Issue トラッカー",
    privatePreview: "非公開の開発プレビュー — 公開ソースリポジトリ、AUR レシピ、リリースアーカイブは準備中です。",
    metaAria: "リリースとダウンロード情報",
    tableApp: "アプリ",
    tableStage: "ステージ",
    tableLatestVersion: "最新バージョン",
    tableArchAur: "Arch AUR",
    tableDirectDownload: "直接ダウンロード",
    previewOnly: "プレビューのみ",
    pending: "未定",
    noReleaseYet: "リリースなし",
  ),
)

#let _strings = _i18n.at(_locale, default: _i18n.en)

#let callout(kind, body) = context {
  if target() == "html" {
    let label = _strings.at(kind, default: kind)
    html.elem("aside", attrs: (class: "docs-callout", "data-kind": kind, "data-label": label), body)
  } else {
    block(inset: 10pt, stroke: 0.6pt + gray, body)
  }
}

#let note(body) = callout("note", body)
#let tip(body) = callout("tip", body)
#let warning(body) = callout("warning", body)

// Theme-adaptive showcase SVGs served from /showcase. Captions are optional.
#let showcase(src, alt, caption: none) = context {
  if target() == "html" {
    let image = html.elem("img", attrs: (src: src, alt: alt, loading: "lazy"))
    let body = if caption == none { image } else { image + html.elem("figcaption", caption) }
    html.elem("figure", attrs: (class: "docs-figure"), body)
  }
}

#let showcase-row(..items) = context {
  let panels = items.pos()
  if target() == "html" {
    html.elem("div", attrs: (class: "docs-figure-row"), panels.join())
  }
}

#let kbd(value) = context {
  if target() == "html" {
    html.elem("kbd", value)
  } else {
    raw(value)
  }
}

#let badge(stage, label) = context {
  let localized = _strings.stages.at(stage, default: label)
  if target() == "html" {
    html.elem(
      "span",
      attrs: (class: "stage-badge", "data-stage": lower(stage)),
      localized,
    )
  } else {
    "[" + localized + "]"
  }
}

#let release-date(date) = context {
  if target() == "html" {
    html.elem("time", attrs: (class: "docs-release-date", datetime: date), date)
  } else {
    date
  }
}

// JavaScript progressively enhances the semantic tab panels in HTML.
#let tab(label, body) = (label: label, body: body)
#let tabs(..items) = context {
  let panels = items.pos()
  if target() == "html" {
    html.elem(
      "div",
      attrs: (class: "docs-tabs"),
      panels.map(panel => html.elem(
        "section",
        attrs: ("data-tab-label": panel.label),
        panel.body,
      )).join(),
    )
  } else {
    panels.map(panel => panel.body).join()
  }
}

#let _find-app(slug) = {
  let matches = _apps-data.apps.filter(item => item.slug == slug)
  if matches.len() == 0 {
    panic("Unknown app slug in apps.json: " + slug)
  }
  matches.at(0)
}

// In HTML, #release-archive opens the tab that holds these commands, in every locale.
#let archive-install(slug) = context {
  let archive = _find-app(slug).archiveName
  let directory = archive.trim(".tar.zst", at: end)
  let commands = raw((
    "sha256sum " + archive + " | grep -Fxf - SHA256SUMS",
    "tar --zstd -xf " + archive,
    "env -C ./" + directory + " python tool/install.py",
    "cd ./" + directory,
  ).join(" &&\n"), block: true, lang: "fish")
  if target() == "html" {
    html.elem("div", attrs: (id: "release-archive"), commands)
  } else {
    commands
  }
}

// Flake inputs and modules for the given apps. Each release ships a Nix asset named after its repository.
#let nix-install(..slugs) = {
  let apps = slugs.pos().map(_find-app)
  let inputs = apps.map(app => {
    let version = app.version.trim("v", at: start)
    let asset = app.repository + "-" + version + "-nix-x86_64.tar.gz"
    let url = _apps-data.githubOwner + "/" + app.repository + "/releases/download/" + app.version + "/" + asset
    "    " + app.repository + ".url = \"tarball+" + url + "\";"
  })
  let modules = apps.map(app => "        inputs." + app.repository + ".nixosModules.default")
  raw((
    "{",
    "  inputs = {",
    "    # Keep your existing inputs here.",
    ..inputs,
    "  };",
    "",
    "  outputs = { nixpkgs, ... }@inputs: {",
    "    nixosConfigurations.my-host = nixpkgs.lib.nixosSystem {",
    "      modules = [",
    "        ./configuration.nix",
    ..modules,
    "      ];",
    "    };",
    "  };",
    "}",
  ).join("\n"), block: true, lang: "nix")
}

#let app-meta(slug) = context {
  let app = _find-app(slug)
  let owner = _apps-data.githubOwner

  if target() == "html" {
    let version-text = if app.version != none {
      app.version + if app.releaseDate != none { " · " + app.releaseDate } else { "" }
    } else {
      _strings.uiPreview
    }

    let meta-items = (
      html.elem("div", attrs: (class: "docs-app-meta-badges"), (
        badge(app.stage, app.stage),
        html.elem("span", attrs: (class: "docs-app-version"), version-text),
        ..if app.coreRequirement != none {
          (html.elem("span", attrs: (class: "docs-app-req"), _strings.requiresCore + app.coreRequirement),)
        } else { () },
      ).join([ ])),
      html.elem("dl", attrs: (class: "docs-app-facts"), {
        html.elem("dt", _strings.license)
        html.elem("dd", app.license)
        if app.aurPackages.len() > 0 {
          html.elem("dt", _strings.archAur)
          html.elem("dd", app.aurPackages.map(pkg => html.elem("code", pkg)).join([ ]))
        }
      }),
    )

    let links = if app.repository != none {
      let repo = owner + "/" + app.repository
      let action-links = (
        ..if app.version != none and app.archiveName != none {
          let tag-url = repo + "/releases/tag/" + app.version
          let archive-url = repo + "/releases/download/" + app.version + "/" + app.archiveName
          let sha-url = repo + "/releases/download/" + app.version + "/SHA256SUMS"
          (
            link(archive-url)[#_strings.downloadArchive],
            link(sha-url)[SHA256SUMS],
            link(tag-url)[#_strings.releaseNotes (#app.version)],
          )
        } else { () },
        link(repo)[#_strings.githubRepo],
        link(repo + "/issues")[#_strings.issueTracker],
      )
      html.elem("div", attrs: (class: "docs-app-actions"), action-links.join([ ]))
    } else {
      html.elem(
        "p",
        attrs: (class: "docs-app-private"),
        _strings.privatePreview,
      )
    }

    html.elem(
      "section",
      attrs: (class: "docs-app-meta", "aria-label": _strings.metaAria),
      meta-items.join() + links,
    )
  } else {
    [*Stage:* #app.stage | *License:* #app.license]
  }
}

#let release-table() = {
  let owner = _apps-data.githubOwner
  table(
    columns: 5,
    table.header(
      [#_strings.tableApp],
      [#_strings.tableStage],
      [#_strings.tableLatestVersion],
      [#_strings.tableArchAur],
      [#_strings.tableDirectDownload],
    ),
    .._apps-data.apps.filter(app => app.at("published", default: true)).map(app => (
      [#link(_prefix + "/docs/" + app.slug)[#app.shortName]],
      [#badge(app.stage, app.stage)],
      if app.version != none { [#raw(app.version) (#app.releaseDate)] } else { [#_strings.previewOnly] },
      if app.aurPackages.len() > 0 {
        app.aurPackages.map(pkg => raw(pkg)).join([, ])
      } else { [#_strings.pending] },
      if app.repository != none and app.version != none and app.archiveName != none {
        let base = owner + "/" + app.repository + "/releases/download/" + app.version
        [#link(base + "/" + app.archiveName)[.tar.zst] · #link(base + "/SHA256SUMS")[SHA256SUMS]]
      } else { [#_strings.noReleaseYet] },
    )).flatten()
  )
}
