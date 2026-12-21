#!/usr/bin/env node
// Compile trusted local Typst content to HTML before Next.js static export.
// Typst currently emits complete HTML documents, so the build extracts <body>
// into a Next.js page shell. No runtime compiler or external service is needed.
//
// English pages define the documentation structure. Each locale reuses that
// structure, compiles the pages it has translated and falls back to the
// English HTML for the rest. Pages record their translation status so the site
// can flag outdated and untranslated pages; see scripts/docs-sources.mjs.
import { execFile } from "node:child_process";
import { copyFileSync, mkdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { promisify } from "node:util";
import {
  ALL_LOCALES,
  SOURCE_LOCALE,
  TRANSLATION_LOCALES,
  docsRoot,
  pagesOf,
  readEnglishDocs,
  readJson,
  readTranslation,
  repoPath,
  root,
} from "./docs-sources.mjs";

const execFileAsync = promisify(execFile);

const DOCS_BUILD_VERSION = 4;
const SITE = "https://apps.remya.top";
// Typst sources and llms.txt go here, for readers of plain text such as AI agents.
const publicRoot = join(root, "public");
const sourcePath = (locale, collection, page) =>
  join(publicRoot, locale === SOURCE_LOCALE ? "" : locale, "docs", collection, `${page}.typ`);

const { apps } = readJson(join(docsRoot, "apps.json"));
const hiddenAppSlugs = new Set(apps.filter((app) => app.published === false).map((app) => app.slug));
const output = join(docsRoot, ".generated");
mkdirSync(output, { recursive: true });

const localesArg = process.argv.find((arg) => arg.startsWith("--locales="));
const targetLocales = localesArg
  ? localesArg.slice("--locales=".length).split(",").filter(Boolean)
  : ALL_LOCALES;

for (const locale of targetLocales) {
  if (!ALL_LOCALES.includes(locale)) {
    throw new Error(`Unknown locale: ${locale}`);
  }
}

function readableText(html) {
  return html
    .replace(/<(script|style)\b[^>]*>[\s\S]*?<\/\1>/gi, " ")
    .replace(/<[^>]*>/g, " ")
    .replace(/&(?:amp|lt|gt|quot|apos|nbsp);/g, (entity) =>
      ({
        "&amp;": "&",
        "&lt;": "<",
        "&gt;": ">",
        "&quot;": '"',
        "&apos;": "'",
        "&nbsp;": " ",
      })[entity] ?? entity,
    )
    .replace(/\s+/g, " ")
    .trim();
}

function enrichHeadings(html) {
  const headings = [];
  const ids = new Set();
  const result = html.replace(
    /<h([1-4])\b([^>]*)>([\s\S]*?)<\/h\1>/gi,
    (element, level, attrs, inner) => {
      const title = readableText(inner);
      const existing = attrs.match(/\bid\s*=\s*["']([^"']+)["']/i)?.[1];
      let id =
        existing ||
        title
          .toLocaleLowerCase("en")
          .replace(/[^\p{L}\p{N}]+/gu, "-")
          .replace(/^-|-$/g, "");
      if (!id) id = "section";
      const base = id;
      let suffix = 2;
      while (ids.has(id)) id = base + "-" + suffix++;
      ids.add(id);
      headings.push({ level: Number(level), id, title });
      if (existing === id) return element;
      if (existing) {
        return element.replace(/\bid\s*=\s*["'][^"']+["']/i, 'id="' + id + '"');
      }
      return "<h" + level + attrs + ' id="' + id + '">' + inner + "</h" + level + ">";
    },
  );
  return { html: result, headings };
}

function localizeInternalLinks(html, locale) {
  if (locale === SOURCE_LOCALE) return html;
  const prefix = `/${locale}`;
  return html.replace(
    /\bhref=(["'])\/(docs(?:\/[^"']*)?|privacy|terms)\1/g,
    (match, quote, target) => {
      if (target.startsWith(`${locale}/`)) return match;
      return `href=${quote}${prefix}/${target}${quote}`;
    },
  );
}

async function compileTypst(source, locale, label) {
  const compiled = join(output, label.replaceAll("/", "--").replace(/\.typ$/, ".html"));
  try {
    await execFileAsync(
      "typst",
      [
        "compile",
        "--root",
        docsRoot,
        "--features",
        "html",
        "--input",
        `locale=${locale}`,
        source,
        compiled,
      ],
      { cwd: root },
    );
  } catch (error) {
    const detail = error.stderr?.toString() || error.message;
    throw new Error(`Typst HTML export failed for ${label}: ${detail}`);
  }
  const exported = readFileSync(compiled, "utf8");
  const body = exported.match(/<body\b[^>]*>([\s\S]*?)<\/body>/i)?.[1];
  if (!body) {
    throw new Error(`Typst did not emit a complete HTML body: ${label}`);
  }
  return enrichHeadings(localizeInternalLinks(body, locale));
}

async function runPool(tasks, concurrency) {
  let nextIndex = 0;
  async function worker() {
    while (nextIndex < tasks.length) {
      const idx = nextIndex++;
      await tasks[idx]();
    }
  }
  const workers = Array.from({ length: Math.min(concurrency, tasks.length) }, () => worker());
  await Promise.all(workers);
}

const pageKey = (collection, page) => `${collection}/${page}`;

// shortcut: strip the two existing localized Locker mentions until those translations are updated.
function stripHiddenLockerMentions(html) {
  return html
    .replace(/<li><a href="[^"]*\/docs\/screen-locker">.*?<\/li>/s, "")
    .replace(/(?:；| *)Screen Locker [^。.<]*(?:<strong>[^<]*<\/strong>[^。.<]*)?[。.]/, "");
}

const allEnglish = readEnglishDocs();
const english = allEnglish.filter((collection) => !hiddenAppSlugs.has(collection.slug));

// English HTML is always compiled: it is the fallback for untranslated pages.
const englishHtml = new Map();
await runPool(
  english.flatMap((collection) =>
    pagesOf(collection).map((page) => async () => {
      const label = `${SOURCE_LOCALE}/${collection.slug}/${page.file}`;
      englishHtml.set(pageKey(collection.slug, page.slug), await compileTypst(page.source, SOURCE_LOCALE, label));
    }),
  ),
  8,
);

const localeBuilds = targetLocales.map((locale) => {
  if (locale === SOURCE_LOCALE) {
    return { locale, issues: [], collections: english };
  }
  const translation = readTranslation(locale, allEnglish);
  return {
    ...translation,
    collections: translation.collections.filter((collection) => !hiddenAppSlugs.has(collection.slug)),
  };
});

for (const locale of targetLocales) {
  rmSync(join(publicRoot, locale === SOURCE_LOCALE ? "" : locale, "docs"), { recursive: true, force: true });
}

const localeTasks = [];
const builtPages = new Map();
for (const { locale, collections } of localeBuilds) {
  const pages = [];
  builtPages.set(locale, pages);
  for (const collection of collections) {
    for (const group of collection.groups) {
      for (const page of group.pages) {
        const slot = pages.push(null) - 1;
        localeTasks.push(async () => {
          const translated = locale !== SOURCE_LOCALE && page.status !== "missing";
          let { html, headings } = translated
            ? await compileTypst(page.source, locale, `${locale}/${collection.slug}/${page.file}`)
            : englishHtml.get(pageKey(collection.slug, page.slug));
          if (!translated) html = localizeInternalLinks(html, locale);
          // The source the reader sees: English where the page is not translated.
          const sourceFile = sourcePath(locale, collection.slug, page.slug);
          mkdirSync(dirname(sourceFile), { recursive: true });
          copyFileSync(page.source, sourceFile);
          if (translated && collection.slug === "start" && page.slug === "index" && hiddenAppSlugs.has("screen-locker")) {
            html = stripHiddenLockerMentions(html);
          }
          pages[slot] = {
            slug: page.slug,
            file: page.file,
            title: page.title,
            description: page.description,
            collection: collection.slug,
            group: group.title,
            audience: group.audience,
            ...(locale === SOURCE_LOCALE ? {} : { translation: page.status }),
            html,
            headings,
            text: readableText(html).slice(0, 40000),
          };
        });
      }
    }
  }
}
await runPool(localeTasks, 8);

for (const { locale, collections, issues } of localeBuilds) {
  const pages = builtPages.get(locale);
  const navigation = collections.map(({ slug, kind, title, description, groups }) => ({
    slug,
    kind,
    title,
    description,
    groups: groups.map(({ title: groupTitle, audience, pages: groupPages }) => ({
      title: groupTitle,
      audience,
      pages: groupPages.map(({ slug: pageSlug, title: pageTitle, description: pageDescription, status }) => ({
        slug: pageSlug,
        title: pageTitle,
        description: pageDescription,
        ...(status ? { translation: status } : {}),
      })),
    })),
  }));
  writeFileSync(
    join(output, `pages.${locale}.json`),
    JSON.stringify({ version: DOCS_BUILD_VERSION, locale, collections: navigation, pages }, null, 2),
  );

  let summary = `${pages.length} pages across ${navigation.length} collections`;
  if (locale !== SOURCE_LOCALE) {
    const count = (status) => pages.filter((page) => page.translation === status).length;
    summary += ` (${count("current")} current, ${count("outdated")} outdated, ${count("missing")} untranslated)`;
  }
  console.log(`docs [${locale}]: compiled ${summary}.`);
  for (const issue of issues) console.warn(`docs [${locale}]: warning: ${issue}`);
}

// https://llmstxt.org
if (targetLocales.includes(SOURCE_LOCALE)) {
  copyFileSync(join(docsRoot, "components.typ"), join(publicRoot, "components.typ"));
  const translations = TRANSLATION_LOCALES.map((locale) => `/${locale}/`).join(", ");
  const sections = english.map(({ slug, title, description, groups }) => {
    const links = pagesOf({ groups }).map(
      (page) => `- [${page.title}](${SITE}/docs/${slug}/${page.slug}.typ): ${page.description}`,
    );
    return `## ${title}\n\n${description}\n\n${links.join("\n")}`;
  });
  // The summary is the site's tagline, siteDescription in app/i18n/messages/en.ts.
  writeFileSync(
    join(publicRoot, "llms.txt"),
    `# Remy'a apps

> Desktop apps for Linux and Hyprland.

These docs are written in Typst. Each link below is the Typst source of a page, as plain text; the same page as HTML is at that address without \`.typ\`, and an \`index\` page is at the address of its folder. Pages import ${SITE}/components.typ. Translations have the same paths under ${translations}; English is the reference.

${sections.join("\n\n")}
`,
  );
}

if (localeBuilds.some(({ locale }) => locale !== SOURCE_LOCALE)) {
  console.log(`docs: run "pnpm docs:i18n" for the translation status of each page (${repoPath(join(docsRoot, "i18n"))}).`);
}
