import Image from "next/image";
import Link from "next/link";
import {
  type AppEntry,
  formatReleaseDate,
  products,
  releaseTagUrl,
  releasesUrl,
} from "../apps-data";
import { getMessages, localizeHref, type Locale, type Messages } from "../i18n";
import { Icon } from "../icons";
import { InstallCommand } from "../install-command";
import { Shape, type ShapeName } from "../shape";
import { StageBadge } from "../stage-badge";

const sectionTitle =
  "text-[clamp(2.25rem,5vw,3.5rem)] leading-[1.05] font-semibold tracking-[-0.02em]";

const appShapes: Record<string, ShapeName> = {
  core: "cookie",
  bar: "sunny",
  "screen-capture": "clover",
  launcher: "flower",
  settings: "cookie",
};

function AppIcon({ app, size = "size-16" }: { app: AppEntry; size?: string }) {
  const shape = appShapes[app.slug] ?? appShapes.core;
  return (
    <span className={`relative grid shrink-0 place-items-center ${size}`}>
      <Shape
        name={shape}
        className="absolute inset-0 size-full text-primary-container transition-transform duration-600 ease-spatial group-hover:rotate-45"
      />
      <Image
        className="relative block size-[62%] object-contain"
        src={app.icon}
        alt=""
        width={48}
        height={48}
        unoptimized
      />
    </span>
  );
}

// Real widget renders from each app's showcase/; the light and dark pair follows the site theme.
function HeroPiece({
  name,
  width,
  height,
  className,
}: {
  name: string;
  width: number;
  height: number;
  className: string;
}) {
  return (["light", "dark"] as const).map((theme) => (
    <Image
      key={theme}
      className={`h-auto ${className} ${theme === "light" ? "dark:hidden" : "hidden dark:block"}`}
      src={`/art/hero-${name}-${theme}.webp`}
      alt=""
      width={width}
      height={height}
      loading="eager"
      unoptimized
    />
  ));
}

function SuitePreview({ caption }: { caption: string }) {
  return (
    <figure className="min-w-0">
      <div className="relative isolate aspect-[1.06]" aria-hidden="true">
        <Shape
          name="cookie"
          className="absolute top-[4%] right-[1%] -z-1 w-[88%] text-primary-container"
        />
        <Shape
          name="clover"
          className="absolute bottom-[2%] left-[1%] -z-1 w-[30%] rotate-12 text-tertiary-container"
        />
        <div className="absolute inset-x-0 top-[3%] flex items-center justify-between rounded-full bg-[#fef7ff] p-[0.6%] shadow-2 dark:bg-[#151218]">
          <HeroPiece name="workspaces" width={820} height={80} className="w-[45%]" />
          <HeroPiece name="system" width={950} height={80} className="w-[52%]" />
        </div>
        <HeroPiece
          name="launcher"
          width={1280}
          height={945}
          className="absolute top-[15%] left-0 w-[84%]"
        />
        <HeroPiece
          name="media"
          width={560}
          height={817}
          className="absolute right-0 bottom-[5%] w-[35%] rounded-[8%/5.5%] shadow-4"
        />
        <HeroPiece
          name="recording"
          width={992}
          height={180}
          className="absolute bottom-[5%] left-[3%] w-[57%]"
        />
      </div>
      <figcaption className="mt-3 text-body-s text-on-surface-variant">
        {caption}
      </figcaption>
    </figure>
  );
}

function AppCard({
  app,
  locale,
  t,
}: {
  app: AppEntry;
  locale: Locale;
  t: Messages;
}) {
  const localizedTagline =
    t.apps[app.slug as keyof Messages["apps"]]?.tagline ?? app.tagline;

  return (
    <article
      data-app-theme={app.slug}
      className="group flex flex-col gap-4 rounded-xl bg-surface-container-low p-6 text-on-surface transition-[border-radius,background-color] duration-450 ease-spatial hover:rounded-xli hover:bg-surface-container lg:p-8"
    >
      <div className="flex items-start justify-between gap-3">
        <AppIcon app={app} />
        <StageBadge stage={app.stage} label={t.stage[app.stage]} />
      </div>
      <div>
        <h3 className="text-title-l font-semibold">{app.name}</h3>
        <p className="mt-1 text-label-m text-on-surface-variant">
          {app.version && app.releaseDate
            ? `${app.version} · ${formatReleaseDate(app.releaseDate, locale)}`
            : t.home.notReleasedYet}
        </p>
      </div>
      <p className="text-body-l text-on-surface-variant">{localizedTagline}</p>
      <div className="mt-auto flex flex-wrap gap-2 pt-2">
        <Link
          className="btn btn-tonal"
          href={localizeHref(locale, `/docs/${app.slug}`)}
          aria-label={t.home.learnMoreAriaTemplate.replace("{name}", app.name)}
        >
          {t.home.learnMore} <Icon name="arrow" />
        </Link>
        {app.version ? (
          <Link
            className="btn btn-text"
            href={localizeHref(locale, `/docs/${app.slug}/install`)}
            aria-label={t.home.installAriaTemplate.replace("{name}", app.name)}
          >
            {t.home.installButton}
          </Link>
        ) : null}
      </div>
    </article>
  );
}

function LatestReleases({ locale, t }: { locale: Locale; t: Messages }) {
  return (
    <div className="min-w-0 rounded-xl bg-surface-container-low p-2">
      <h3 id="releases-title" className="px-4 pt-4 pb-2 text-title-m font-medium">
        {t.home.latestReleasesHeading}
      </h3>
      <ul className="m-0 list-none p-0" aria-labelledby="releases-title">
        {products.map((app) => {
          const release = app.version
            ? (releaseTagUrl(app, app.version) ?? releasesUrl(app))
            : null;
          return (
            <li
              key={app.slug}
              data-app-theme={app.slug}
              className="flex flex-wrap items-center gap-x-4 gap-y-1 rounded-lg px-4 py-3 text-on-surface hover:bg-surface-container"
            >
              <AppIcon app={app} size="size-10" />
              <span className="min-w-0 flex-1">
                <span className="block text-body-l font-medium">{app.name}</span>
                <span className="block text-body-s text-on-surface-variant">
                  {app.version && app.releaseDate ? (
                    <>
                      {app.version} ·{" "}
                      <time dateTime={app.releaseDate}>
                        {formatReleaseDate(app.releaseDate, locale)}
                      </time>
                    </>
                  ) : (
                    t.home.noPublicReleaseYet
                  )}
                </span>
              </span>
              <StageBadge stage={app.stage} label={t.stage[app.stage]} />
              <span className="flex flex-wrap gap-1 max-[520px]:w-full max-[520px]:ps-14">
                <Link
                  className="btn btn-text"
                  href={localizeHref(locale, `/docs/${app.slug}`)}
                  aria-label={t.home.docsAriaTemplate.replace("{name}", app.name)}
                >
                  <Icon name="book" /> {t.nav.docs}
                </Link>
                {release ? (
                  <a
                    className="btn btn-text"
                    href={release}
                    aria-label={t.home.releaseAriaTemplate
                      .replace("{name}", app.name)
                      .replace("{version}", app.version ?? "")}
                  >
                    {t.home.releaseLabel} <Icon name="external" />
                  </a>
                ) : null}
              </span>
            </li>
          );
        })}
      </ul>
    </div>
  );
}

export function HomeView({ locale }: { locale: Locale }) {
  const t = getMessages(locale);

  return (
    <div className="flex flex-col gap-[clamp(4rem,9vw,7.5rem)]">
      <section className="grid items-center gap-[clamp(2.5rem,5vw,5rem)] pt-[clamp(2.5rem,7vw,6rem)] lg:grid-cols-[0.9fr_1.1fr]">
        <div className="flex flex-col items-start gap-6">
          <p className="inline-flex min-h-8 items-center gap-2 rounded-sm bg-surface-container-high px-3 text-label-l font-medium text-on-surface-variant">
            <Shape name="sunny" className="size-4 text-primary" /> {t.home.heroBadge}
          </p>
          <h1 className="text-[clamp(3.25rem,8vw,6.25rem)] leading-[1.05] font-semibold tracking-[-0.035em] [font-stretch:110%]">
            {t.home.heroTitlePrefix}
            <span className="text-primary">{t.home.heroTitleAccent}</span>
          </h1>
          <p className="max-w-[38ch] text-[clamp(1.0625rem,1.6vw,1.375rem)] leading-[1.45] text-on-surface-variant">
            {t.home.heroSubtitle}
          </p>
          <div className="flex flex-wrap gap-3 pt-2">
            <Link
              className="btn btn-m btn-filled"
              href={localizeHref(locale, "/docs/start")}
            >
              {t.home.getStarted} <Icon name="arrow" />
            </Link>
            <a className="btn btn-m btn-tonal" href="#apps">
              {t.home.browseApps} <Icon name="down" />
            </a>
          </div>
        </div>
        <SuitePreview caption={t.home.previewCaption} />
      </section>

      <section className="scroll-mt-24" id="apps" aria-labelledby="apps-title">
        <div className="mb-8 flex flex-col gap-3">
          <h2 id="apps-title" className={sectionTitle}>
            {t.home.appsHeading}
          </h2>
          <p className="max-w-[52ch] text-body-l text-on-surface-variant">
            {t.home.appsSubtitle}
          </p>
        </div>
        <div className="grid gap-4 sm:grid-cols-2">
          {products.map((app) => (
            <AppCard key={app.slug} app={app} locale={locale} t={t} />
          ))}
        </div>
      </section>

      <section
        className="grid scroll-mt-24 gap-8 lg:grid-cols-[0.85fr_1.15fr]"
        id="install"
        aria-labelledby="install-title"
      >
        <div className="flex flex-col items-start gap-4">
          <h2 id="install-title" className={sectionTitle}>
            {t.home.installHeading}
          </h2>
          <p className="max-w-[42ch] text-body-l text-on-surface-variant">
            {t.home.installSubtitleBeforeCode}
            <code className="rounded-xs bg-surface-container-high px-1.5 py-0.5 text-body-m">
              paru
            </code>
            {t.home.installSubtitleAfterCode}
          </p>
          <div className="flex flex-wrap gap-2 pt-2">
            <Link
              className="btn btn-tonal"
              href={localizeHref(locale, "/docs/start/install")}
            >
              <Icon name="book" /> {t.home.stepByStepGuide}
            </Link>
            <Link
              className="btn btn-text"
              href={localizeHref(locale, "/docs/start/release-notes")}
            >
              {t.home.releaseNotesLink}
            </Link>
          </div>
        </div>
        <div className="grid min-w-0 gap-4">
          <InstallCommand
            label={t.home.betaInstallLabel}
            command="paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin remya-launcher-bin"
            copyLabel={t.copy.button}
            copiedLabel={t.copy.copied}
            copyFailedLabel={t.copy.failed}
            copyAriaLabel={t.copy.ariaLabelTemplate.replace(
              "{label}",
              t.home.betaInstallLabel,
            )}
          />
          <LatestReleases locale={locale} t={t} />
        </div>
      </section>
    </div>
  );
}
