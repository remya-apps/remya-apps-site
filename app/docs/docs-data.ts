import { readFileSync } from "node:fs";
import { join } from "node:path";
import { DEFAULT_LOCALE, localizeHref, type Locale } from "../i18n/locales";

export type Heading = { level: number; id: string; title: string };
export type Audience = "user" | "developer";
/**
 * How a localized page relates to its English source. English pages have no
 * status; `missing` pages carry the English text.
 */
export type TranslationStatus = "current" | "outdated" | "missing";
export type PageLink = {
  slug: string;
  title: string;
  description: string;
  translation?: TranslationStatus;
};
export type DocGroup = { title: string; audience: Audience; pages: PageLink[] };
export type DocCollection = {
  slug: string;
  kind: "guide" | "app" | "platform";
  title: string;
  description: string;
  groups: DocGroup[];
};
export type DocPage = PageLink & {
  collection: string;
  file: string;
  group: string;
  audience: Audience;
  html: string;
  text: string;
  headings: Heading[];
};
type DocsBuild = { version: number; locale: string; collections: DocCollection[]; pages: DocPage[] };

const cache = new Map<Locale, DocsBuild>();

function docsBuild(locale: Locale = DEFAULT_LOCALE): DocsBuild {
  const existing = cache.get(locale);
  if (existing) return existing;
  const file = join(process.cwd(), "docs", ".generated", `pages.${locale}.json`);
  const data = JSON.parse(readFileSync(file, "utf8")) as DocsBuild;
  if (data.version !== 4) throw new Error("Incompatible Typst docs build output");
  cache.set(locale, data);
  return data;
}

export const docHref = (
  collection: string,
  page: string,
  locale: Locale = DEFAULT_LOCALE,
) => localizeHref(locale, "/docs/" + collection + (page === "index" ? "" : "/" + page));

/** Where a page's Typst source is served, as plain text: its address plus .typ, index included. */
export const docSourceHref = (
  collection: string,
  page: string,
  locale: Locale = DEFAULT_LOCALE,
) => localizeHref(locale, `/docs/${collection}/${page}.typ`);

export const allCollections = (locale: Locale = DEFAULT_LOCALE) =>
  docsBuild(locale).collections;

export const collectionBySlug = (slug: string, locale: Locale = DEFAULT_LOCALE) =>
  docsBuild(locale).collections.find((item) => item.slug === slug);

export const docPage = (
  collection: string,
  slug: string,
  locale: Locale = DEFAULT_LOCALE,
) =>
  docsBuild(locale).pages.find(
    (item) => item.collection === collection && item.slug === slug,
  );

/** Pages of a collection in sidebar order (guide groups, then developer groups). */
export function orderedPages(collection: DocCollection) {
  return [...collection.groups]
    .sort((a, b) => Number(a.audience === "developer") - Number(b.audience === "developer"))
    .flatMap((group) => group.pages);
}

export function docsSearchIndex(locale: Locale = DEFAULT_LOCALE) {
  const build = docsBuild(locale);
  const titles = new Map(build.collections.map((item) => [item.slug, item.title]));
  return build.pages.map((page) => ({
    href: docHref(page.collection, page.slug, locale),
    title: page.title,
    description: page.description,
    context: titles.get(page.collection) + " · " + page.group,
    text: page.text,
  }));
}
