"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import type { ComponentProps } from "react";

/**
 * Drop-in for next/link that handles in-page anchors ("/#writing") itself.
 *
 * Next 16.2's router appends the hash to a canonical URL that can already
 * carry one, so clicking the same anchor link repeatedly on the homepage
 * grows the URL ("/#writing#writing#writing"). When the target is on the
 * current page we scroll to it and set the hash directly; navigating from
 * another page still goes through the router.
 */
export function HashLink({
  href,
  onClick,
  ...props
}: Omit<ComponentProps<typeof Link>, "href"> & { href: string }) {
  const pathname = usePathname();

  return (
    <Link
      href={href}
      onClick={(event) => {
        onClick?.(event);
        if (event.defaultPrevented) return;
        // Leave modified clicks (new tab, etc.) to the browser.
        if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) {
          return;
        }

        const hashIndex = href.indexOf("#");
        if (hashIndex === -1) return;
        const path = href.slice(0, hashIndex) || pathname;
        if (path !== pathname) return;

        const id = decodeURIComponent(href.slice(hashIndex + 1));
        const target = document.getElementById(id);
        if (!target) return;

        event.preventDefault();
        const reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
        target.scrollIntoView({ behavior: reduce ? "auto" : "smooth", block: "start" });
        if (window.location.hash !== `#${id}`) {
          window.history.pushState(null, "", `${pathname}#${id}`);
        }
      }}
      {...props}
    />
  );
}
