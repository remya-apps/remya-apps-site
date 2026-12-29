"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useRef, useState } from "react";
import { Icon } from "./icons";

export type NavGroup = {
  title: string;
  audience: "user" | "developer";
  pages: { href: string; title: string }[];
};
type SearchEntry = {
  href: string;
  title: string;
  description: string;
  context: string;
  text: string;
};

export type DocsSearchLabels = {
  button: string;
  dialogAriaLabel: string;
  placeholder: string;
  close: string;
  noMatches: string;
};

export type DocsEnhancementLabels = {
  copy: string;
  copied: string;
  copyFailed: string;
  copyAriaTemplate: string;
  dataTableAriaLabel: string;
  tabDefaultTemplate: string;
};

export function DocsNavigation({
  groups,
  ariaLabel,
}: {
  groups: NavGroup[];
  ariaLabel: string;
}) {
  const pathname = usePathname().replace(/\/$/, "");
  const ordered = [...groups].sort(
    (a, b) => Number(a.audience === "developer") - Number(b.audience === "developer"),
  );
  return (
    <nav
      aria-label={ariaLabel}
      className="grid gap-4 max-[760px]:-mx-4 max-[760px]:flex max-[760px]:gap-2 max-[760px]:overflow-x-auto max-[760px]:px-4 max-[760px]:pb-1"
    >
      {ordered.map((group, groupIndex) => {
        const developer = group.audience === "developer";
        const labelId = "docs-nav-group-" + groupIndex;
        return (
          <div
            key={group.title}
            role="group"
            aria-labelledby={labelId}
            className={`grid gap-0.5 ${developer ? "border-t border-outline-variant pt-4" : ""} max-[760px]:flex max-[760px]:gap-2 max-[760px]:border-t-0 max-[760px]:pt-0 ${developer ? "max-[760px]:border-s max-[760px]:ps-2" : ""}`}
          >
            <p
              id={labelId}
              className={`flex min-h-8 items-center gap-2 px-4 text-label-m font-medium text-on-surface-variant ${groupIndex === 0 && !developer ? "sr-only" : ""} max-[760px]:sr-only`}
            >
              {developer && <Icon name="code" className="size-4.5" />}
              {group.title}
            </p>
            {group.pages.map((page) => {
              const current = pathname === page.href;
              return (
                <Link
                  key={page.href}
                  href={page.href}
                  aria-current={current ? "page" : undefined}
                  className="state-layer flex min-h-11 items-center rounded-full px-4 text-label-l font-medium text-on-surface-variant no-underline transition-colors duration-200 ease-effects aria-[current=page]:bg-secondary-container aria-[current=page]:font-semibold aria-[current=page]:text-on-secondary-container max-[760px]:min-h-10 max-[760px]:flex-none max-[760px]:whitespace-nowrap max-[760px]:inset-ring max-[760px]:inset-ring-outline-variant max-[760px]:aria-[current=page]:inset-ring-0"
                >
                  {page.title}
                </Link>
              );
            })}
          </div>
        );
      })}
    </nav>
  );
}

export function DocsSearch({
  documents,
  labels,
}: {
  documents: SearchEntry[];
  labels: DocsSearchLabels;
}) {
  const [query, setQuery] = useState("");
  const dialogRef = useRef<HTMLDialogElement>(null);
  const inputRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    function onKeyDown(event: KeyboardEvent) {
      if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === "k") {
        event.preventDefault();
        const dialog = dialogRef.current;
        if (!dialog) return;
        if (dialog.open) {
          dialog.close();
        } else {
          dialog.showModal();
          inputRef.current?.focus();
        }
      }
    }
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, []);

  useEffect(() => {
    const dialog = dialogRef.current;
    if (!dialog || "closedBy" in HTMLDialogElement.prototype) return;
    let pressedOutside = false;
    const isOutside = (event: PointerEvent) => {
      const rect = dialog.getBoundingClientRect();
      return (
        event.clientX < rect.left ||
        event.clientX > rect.right ||
        event.clientY < rect.top ||
        event.clientY > rect.bottom
      );
    };
    function onPointerDown(event: PointerEvent) {
      pressedOutside = isOutside(event);
    }
    function onPointerUp(event: PointerEvent) {
      if (dialog?.open && pressedOutside && isOutside(event)) {
        dialog.close();
      }
      pressedOutside = false;
    }
    dialog.addEventListener("pointerdown", onPointerDown);
    dialog.addEventListener("pointerup", onPointerUp);
    return () => {
      dialog.removeEventListener("pointerdown", onPointerDown);
      dialog.removeEventListener("pointerup", onPointerUp);
    };
  }, []);

  const terms = query.toLocaleLowerCase().trim().split(/\s+/).filter(Boolean);
  const matches = (terms.length
    ? documents.filter((doc) => {
        const search = [doc.title, doc.description, doc.context, doc.text]
          .join(" ")
          .toLocaleLowerCase();
        return terms.every((word) => search.includes(word));
      })
    : documents
  ).slice(0, 12);

  return (
    <>
      <button
        className="state-layer flex h-12 min-w-[min(17rem,100%)] cursor-pointer items-center gap-3 rounded-full border-0 bg-surface-container-high ps-4 pe-2 text-body-l text-on-surface-variant [@media(width<=570px)]:min-w-0"
        type="button"
        onClick={() => {
          dialogRef.current?.showModal();
          inputRef.current?.focus();
        }}
        aria-haspopup="dialog"
      >
        <Icon name="search" />
        <span>{labels.button}</span>
        <kbd className="ms-auto rounded-sm bg-surface-container-highest px-2 py-1 font-sans text-label-m font-medium [@media(width<=570px)]:hidden">
          Ctrl K
        </kbd>
      </button>
      <dialog
        ref={dialogRef}
        className="mx-auto mt-[min(16vh,7rem)] mb-auto max-h-[75vh] w-[min(calc(100vw-2rem),40rem)] flex-col overflow-hidden rounded-xl border-0 bg-surface-container-high p-0 text-on-surface shadow-3 open:flex backdrop:overflow-hidden backdrop:overscroll-contain backdrop:bg-black/40 [&:modal]:overscroll-contain"
        aria-label={labels.dialogAriaLabel}
        onClose={() => setQuery("")}
        {...({ closedby: "any" } as Record<string, string>)}
      >
        <div className="flex items-center gap-2 border-b border-outline-variant py-2 ps-4 pe-2">
          <Icon name="search" className="size-6 text-on-surface-variant" />
          <label className="sr-only" htmlFor="docs-search-input">
            {labels.button}
          </label>
          <input
            id="docs-search-input"
            className="h-12 min-w-0 flex-1 border-0 bg-transparent px-2 text-body-l text-on-surface outline-none placeholder:text-on-surface-variant focus-visible:outline-none"
            ref={inputRef}
            value={query}
            onChange={(event) => setQuery(event.target.value)}
            placeholder={labels.placeholder}
            autoComplete="off"
          />
          <button
            className="state-layer grid size-12 cursor-pointer place-items-center rounded-full border-0 bg-transparent text-on-surface-variant"
            type="button"
            onClick={() => dialogRef.current?.close()}
            aria-label={labels.close}
          >
            <Icon name="close" />
          </button>
        </div>
        <div
          className="grid max-h-[57vh] min-h-0 gap-1 overflow-y-auto overscroll-contain p-2"
          aria-live="polite"
        >
          {matches.length ? (
            matches.map((doc) => (
              <Link
                key={doc.href}
                className="state-layer grid gap-0.5 rounded-lg px-4 py-3 no-underline focus-visible:bg-secondary-container focus-visible:text-on-secondary-container"
                href={doc.href}
                onClick={() => dialogRef.current?.close()}
              >
                <small className="text-label-m font-medium text-primary">
                  {doc.context}
                </small>
                <strong className="text-title-m font-medium">{doc.title}</strong>
                <span className="text-body-m text-on-surface-variant">
                  {doc.description}
                </span>
              </Link>
            ))
          ) : (
            <p className="p-4 text-body-m text-on-surface-variant">
              {labels.noMatches}
            </p>
          )}
        </div>
      </dialog>
    </>
  );
}

const sourceActionClass =
  "state-layer inline-flex h-9 cursor-pointer items-center gap-2 rounded-full border-0 bg-transparent px-3 text-label-l font-medium text-on-surface-variant no-underline hover:text-on-surface";

/** Copies the page's Typst source, or opens it as plain text, for reading or for an AI agent. */
export function DocsSourceActions({
  href,
  labels,
}: {
  href: string;
  labels: { copy: string; copied: string; copyFailed: string; source: string };
}) {
  const [state, setState] = useState<string>();
  return (
    <div className="flex flex-wrap items-center gap-1">
      <button
        className={sourceActionClass}
        type="button"
        onClick={async () => {
          try {
            const text = fetch(href).then((response) => {
              if (!response.ok) throw new Error(response.statusText);
              return response.text();
            });
            // Safari wants the write to start within the click, so the text is a promise.
            await navigator.clipboard.write([new ClipboardItem({ "text/plain": text })]);
            setState(labels.copied);
          } catch {
            setState(labels.copyFailed);
          }
          window.setTimeout(() => setState(undefined), 1600);
        }}
      >
        <Icon name={state === labels.copied ? "check" : "copy"} className="size-4.5" />
        <span aria-live="polite">{state ?? labels.copy}</span>
      </button>
      <a className={sourceActionClass} href={href} type="text/plain">
        <Icon name="code" className="size-4.5" />
        {labels.source}
      </a>
    </div>
  );
}

export function DocsEnhancements({ labels }: { labels: DocsEnhancementLabels }) {
  useEffect(() => {
    const article = document.querySelector(".docs-typst-content");
    if (!article) return;

    // Progressive enhancement: preserve the Typst-generated semantic <pre>.
    article.querySelectorAll<HTMLPreElement>("pre").forEach((pre) => {
      if (pre.dataset.docsEnhanced) return;
      pre.dataset.docsEnhanced = "true";
      const code = pre.querySelector("code");
      const lang = code?.getAttribute("data-lang") || pre.getAttribute("data-lang") || "text";
      const frame = document.createElement("div");
      frame.className = "docs-code-frame";
      const toolbar = document.createElement("div");
      toolbar.className = "docs-code-toolbar";
      const label = document.createElement("span");
      label.textContent = lang;
      const button = document.createElement("button");
      button.type = "button";
      button.textContent = labels.copy;
      button.setAttribute(
        "aria-label",
        labels.copyAriaTemplate.replace("{lang}", lang),
      );
      button.addEventListener("click", async () => {
        try {
          await navigator.clipboard.writeText(
            code?.textContent ?? pre.textContent ?? "",
          );
          button.textContent = labels.copied;
        } catch {
          button.textContent = labels.copyFailed;
        }
        window.setTimeout(() => {
          button.textContent = labels.copy;
        }, 1600);
      });
      toolbar.append(label, button);
      pre.replaceWith(frame);
      frame.append(toolbar, pre);
    });

    // Progressive enhancement: wrap tables in a keyboard-scrollable region.
    article.querySelectorAll<HTMLTableElement>("table").forEach((table) => {
      if (table.closest(".docs-table-wrap")) return;
      const wrap = document.createElement("div");
      wrap.className = "docs-table-wrap";
      wrap.tabIndex = 0;
      wrap.setAttribute("role", "region");
      wrap.setAttribute("aria-label", labels.dataTableAriaLabel);
      table.replaceWith(wrap);
      wrap.append(table);
    });

    // The HTML is useful without JS: all panels are readable until enhanced.
    let linked: Element | null = null;
    try {
      linked = document.getElementById(decodeURIComponent(location.hash.slice(1)));
    } catch {
      // A malformed fragment links nowhere.
    }
    let landing = linked && article.contains(linked) ? linked : null;
    let collapsed = false;
    article
      .querySelectorAll<HTMLElement>(".docs-tabs")
      .forEach((group, groupIndex) => {
        if (group.dataset.enhanced) return;
        const panes = Array.from(
          group.querySelectorAll<HTMLElement>(":scope > section[data-tab-label]"),
        );
        if (panes.length < 2) return;
        group.dataset.enhanced = "true";
        const tabList = document.createElement("div");
        tabList.className = "docs-tab-list";
        tabList.setAttribute("role", "tablist");
        const buttons: HTMLButtonElement[] = [];
        panes.forEach((pane, index) => {
          const button = document.createElement("button");
          const prefix = "docs-tab-" + groupIndex + "-" + index;
          button.id = prefix;
          button.type = "button";
          button.setAttribute("role", "tab");
          button.setAttribute("aria-controls", prefix + "-panel");
          button.textContent =
            pane.dataset.tabLabel ||
            labels.tabDefaultTemplate.replace("{index}", String(index + 1));
          pane.id = prefix + "-panel";
          pane.setAttribute("role", "tabpanel");
          pane.setAttribute("aria-labelledby", prefix);
          buttons.push(button);
          tabList.append(button);
        });
        function select(index: number, focus = false) {
          panes.forEach((pane, n) => {
            pane.hidden = n !== index;
          });
          buttons.forEach((button, n) => {
            button.setAttribute("aria-selected", String(n === index));
            button.tabIndex = n === index ? 0 : -1;
          });
          if (focus) buttons[index]?.focus();
        }
        buttons.forEach((button, index) => {
          button.addEventListener("click", () => select(index));
          button.addEventListener("keydown", (event) => {
            let next = index;
            if (event.key === "ArrowRight") next = (index + 1) % buttons.length;
            else if (event.key === "ArrowLeft")
              next = (index + buttons.length - 1) % buttons.length;
            else if (event.key === "Home") next = 0;
            else if (event.key === "End") next = buttons.length - 1;
            else return;
            event.preventDefault();
            select(next, true);
          });
        });
        group.prepend(tabList);
        collapsed = true;
        // A fragment inside a panel opens that panel and shows the whole tab group.
        const linkedIndex = panes.findIndex((pane) => pane.contains(linked));
        if (linkedIndex >= 0) landing = group;
        select(Math.max(linkedIndex, 0));
      });
    // Hiding panels moves the content below them, so return to the linked section.
    if (collapsed) landing?.scrollIntoView({ behavior: "instant" });
  }, [labels]);
  return null;
}
