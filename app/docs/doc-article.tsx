import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import {
  alternateLanguages,
  DEFAULT_LOCALE,
  getMessages,
  localizeHref,
  type Locale,
  type Messages,
} from "../i18n";
import {
  collectionBySlug,
  docHref,
  docPage,
  docSourceHref,
  orderedPages,
  type TranslationStatus,
} from "./docs-data";
import { DocsEnhancements, DocsSourceActions } from "./docs-ui";
import { Icon } from "./icons";

export function docMetadata(
  collectionSlug: string,
  slug: string,
  locale: Locale,
): Metadata {
  const collection = collectionBySlug(collectionSlug, locale);
  const page = docPage(collectionSlug, slug, locale);
  if (!collection || !page) return {};
  const path = "/docs/" + collectionSlug + (slug === "index" ? "" : "/" + slug);
  return {
    title: slug === "index" ? collection.title : page.title,
    description: slug === "index" ? collection.description : page.description,
    alternates: {
      languages: alternateLanguages(path),
      // The page as Typst source, for AI agents and other readers of plain text.
      types: { "text/plain": docSourceHref(collectionSlug, slug, locale) },
    },
  };
}

const pagerClass =
  "state-layer flex min-h-18 items-center gap-3 rounded-xl bg-surface-container-low px-5 py-3 no-underline";

/** Flags localized pages whose English source changed or that are not translated yet. */
function TranslationNotice({
  status,
  englishHref,
  messages,
}: {
  status?: TranslationStatus;
  englishHref: string;
  messages: Messages["docs"];
}) {
  if (status !== "outdated" && status !== "missing") return null;
  const outdated = status === "outdated";
  return (
    <aside
      className={`mb-6 flex flex-wrap items-center gap-x-4 gap-y-3 rounded-xl px-5 py-4 text-body-m ${
        outdated
          ? "bg-tertiary-container text-on-tertiary-container"
          : "bg-surface-container-high text-on-surface-variant"
      }`}
      data-translation={status}
    >
      <Icon name="translate" className="size-6" />
      <p className="m-0 min-w-0 flex-1">
        {outdated ? messages.translationOutdated : messages.translationMissing}
      </p>
      {outdated && (
        <Link
          className="rounded-xs font-medium whitespace-nowrap text-inherit underline underline-offset-2"
          href={englishHref}
          hrefLang="en"
        >
          {messages.readEnglishVersion}
        </Link>
      )}
    </aside>
  );
}

export function DocArticle({
  collection: collectionSlug,
  slug,
  locale,
}: {
  collection: string;
  slug: string;
  locale: Locale;
}) {
  const t = getMessages(locale);
  const collection = collectionBySlug(collectionSlug, locale);
  const page = docPage(collectionSlug, slug, locale);
  if (!collection || !page) notFound();
  const pages = orderedPages(collection);
  const index = pages.findIndex((item) => item.slug === slug);
  const previous = pages[index - 1];
  const next = pages[index + 1];
  const tocHeadings = page.headings.filter(
    (heading) => heading.level === 2 || heading.level === 3,
  );

  return (
    <>
      <div className="mt-4 mb-6 flex flex-wrap items-center justify-between gap-x-4 gap-y-2">
      <nav aria-label={t.docs.breadcrumbAriaLabel}>
        <ol className="m-0 flex list-none flex-wrap items-center gap-1 p-0 text-label-l text-on-surface-variant">
          <li>
            <Link
              className="rounded-xs px-1 no-underline hover:text-on-surface hover:underline"
              href={localizeHref(locale, "/docs")}
            >
              {t.docs.breadcrumbDocs}
            </Link>
          </li>
          <li aria-hidden="true">/</li>
          {slug === "index" ? (
            <li>
              <span className="px-1 font-medium text-on-surface" aria-current="page">
                {collection.title}
              </span>
            </li>
          ) : (
            <>
              <li>
                <Link
                  className="rounded-xs px-1 no-underline hover:text-on-surface hover:underline"
                  href={docHref(collectionSlug, "index", locale)}
                >
                  {collection.title}
                </Link>
              </li>
              <li aria-hidden="true">/</li>
              <li>
                <span className="px-1 font-medium text-on-surface" aria-current="page">
                  {page.title}
                </span>
              </li>
            </>
          )}
        </ol>
      </nav>
      <DocsSourceActions
        href={docSourceHref(collectionSlug, slug, locale)}
        labels={{
          copy: t.docs.copyPageSource,
          copied: t.docs.codeCopied,
          copyFailed: t.docs.codeCopyFailed,
          source: t.docs.pageSource,
        }}
      />
      </div>
      <div className="grid grid-cols-[minmax(0,1fr)_13rem] gap-[clamp(1rem,3vw,2.5rem)] [@media(width<=1050px)]:grid-cols-1">
        <article className="min-w-0 max-w-[75ch] text-body-l">
          {/* Only repository-owned .typ files are compiled: never pass untrusted HTML here. */}
          <TranslationNotice
            status={page.translation}
            englishHref={docHref(collectionSlug, slug, DEFAULT_LOCALE)}
            messages={t.docs}
          />
          <div
            className="docs-typst-content"
            lang={page.translation === "missing" ? DEFAULT_LOCALE : undefined}
            dangerouslySetInnerHTML={{ __html: page.html }}
          />
          <DocsEnhancements
            key={`${locale}/${collectionSlug}/${slug}`}
            labels={{
              copy: t.docs.codeCopy,
              copied: t.docs.codeCopied,
              copyFailed: t.docs.codeCopyFailed,
              copyAriaTemplate: t.docs.codeCopyAriaTemplate,
              dataTableAriaLabel: t.docs.dataTableAriaLabel,
              tabDefaultTemplate: t.docs.tabDefaultTemplate,
            }}
          />
          <nav
            className="mt-12 grid grid-cols-2 gap-3 [@media(width<=570px)]:grid-cols-1"
            aria-label={t.docs.prevNextAriaLabel}
          >
            {previous ? (
              <Link
                className={pagerClass}
                href={docHref(collectionSlug, previous.slug, locale)}
                rel="prev"
              >
                <Icon name="back" className="size-6 text-on-surface-variant" />
                <span className="grid">
                  <small className="text-label-m font-medium text-on-surface-variant">
                    {t.docs.previous}
                  </small>
                  <strong className="text-title-m font-medium">
                    {previous.title}
                  </strong>
                </span>
              </Link>
            ) : (
              <span />
            )}
            {next ? (
              <Link
                className={`${pagerClass} justify-end text-end`}
                href={docHref(collectionSlug, next.slug, locale)}
                rel="next"
              >
                <span className="grid">
                  <small className="text-label-m font-medium text-on-surface-variant">
                    {t.docs.next}
                  </small>
                  <strong className="text-title-m font-medium">{next.title}</strong>
                </span>
                <Icon name="forward" className="size-6 text-on-surface-variant" />
              </Link>
            ) : (
              <span />
            )}
          </nav>
        </article>
        {tocHeadings.length > 0 && (
          <aside
            className="sticky top-6 max-h-[80vh] self-start overflow-y-auto [@media(width<=1050px)]:hidden"
            aria-labelledby="docs-toc-title"
          >
            <p
              id="docs-toc-title"
              className="mb-2 px-3 text-label-l font-medium text-on-surface-variant"
            >
              {t.docs.onThisPage}
            </p>
            <nav className="grid gap-0.5" aria-labelledby="docs-toc-title">
              {tocHeadings.map((heading) => (
                <a
                  key={heading.id}
                  className="state-layer flex min-h-10 items-center rounded-full px-3 py-1.5 text-body-m text-on-surface-variant no-underline hover:text-on-surface data-[level=3]:ps-6"
                  data-level={heading.level}
                  href={"#" + heading.id}
                >
                  {heading.title}
                </a>
              ))}
            </nav>
          </aside>
        )}
      </div>
    </>
  );
}
