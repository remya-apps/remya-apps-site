import appsData from "../docs/apps.json";
import { DEFAULT_LOCALE, type Locale } from "./i18n/locales";

export type AppStage = "Beta" | "Dev" | "Preview" | "Release";

export type AppRelease = {
  version: string;
  date: string;
  stage: AppStage;
  summary: string;
};

export type AppEntry = {
  slug: string;
  name: string;
  shortName: string;
  icon: string;
  stage: AppStage;
  version: string | null;
  releaseDate: string | null;
  coreRequirement: string | null;
  repository: string | null;
  aurPackages: string[];
  installCommand: string | null;
  archiveName: string | null;
  techStack: string;
  license: string;
  tagline: string;
  releases: AppRelease[];
};

export const GITHUB_OWNER = appsData.githubOwner;
export const apps = appsData.apps.filter((app) => app.published !== false) as AppEntry[];
// Core is the shared background service, not an app people choose.
export const products = apps.filter((app) => app.slug !== "core");

export function appBySlug(slug: string): AppEntry | undefined {
  return apps.find((entry) => entry.slug === slug);
}

export function repoUrl(app: AppEntry): string | null {
  return app.repository ? `${GITHUB_OWNER}/${app.repository}` : null;
}

export function releasesUrl(app: AppEntry): string | null {
  return app.repository ? `${GITHUB_OWNER}/${app.repository}/releases` : null;
}

export function releaseTagUrl(app: AppEntry, version: string): string | null {
  return app.repository
    ? `${GITHUB_OWNER}/${app.repository}/releases/tag/${version}`
    : null;
}

export function checksumsUrl(app: AppEntry): string | null {
  return app.repository && app.version
    ? `${GITHUB_OWNER}/${app.repository}/releases/download/${app.version}/SHA256SUMS`
    : null;
}

const formatters = new Map<string, Intl.DateTimeFormat>();

export function formatReleaseDate(
  isoDate: string,
  locale: Locale = DEFAULT_LOCALE,
): string {
  let formatter = formatters.get(locale);
  if (!formatter) {
    formatter = new Intl.DateTimeFormat(locale, {
      dateStyle: "medium",
      timeZone: "UTC",
    });
    formatters.set(locale, formatter);
  }
  return formatter.format(new Date(isoDate));
}
