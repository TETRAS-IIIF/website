"""Checks the built pages: nothing loaded from another site, no dead button, title,
description, one h1, image texts, and whether search engines may list them.

Usage: check_html.py <folder> [--noindex]
"""
import re
import sys
from html.parser import HTMLParser
from pathlib import Path

LOADED = {"script": "src", "img": "src", "iframe": "src", "video": "src", "audio": "src", "source": "src"}
LOADED_LINKS = {"stylesheet", "preload", "icon", "manifest", "preconnect", "dns-prefetch", "modulepreload"}
REMOTE = re.compile(r"^(https?:)?//")
CSS_REMOTE = re.compile(r"""(?:url\(\s*['"]?|@import\s+['"])((?:https?:)?//[^'")]+)""")


class Page(HTMLParser):
    def __init__(self):
        super().__init__()
        self.errors, self.meta, self.title, self.h1, self.redirect = [], {}, "", 0, False
        self._in = None

    def handle_starttag(self, tag, attrs):
        a = {k: v or "" for k, v in attrs}
        self._in = tag
        if REMOTE.match(a.get(LOADED.get(tag, ""), "")):
            self.errors.append(f"loads {a[LOADED[tag]]}")
        if tag == "link" and LOADED_LINKS & set(a.get("rel", "").split()) and REMOTE.match(a.get("href", "")):
            self.errors.append(f"loads {a['href']}")
        if tag == "a" and a.get("href", "?") in ("", "#"):
            self.errors.append("has a link that goes nowhere")
        if tag == "img" and "alt" not in a:
            self.errors.append(f"has an image without alt: {a.get('src')}")
        if tag == "h1":
            self.h1 += 1
        if tag == "meta":
            self.meta[a.get("name", "")] = a.get("content", "")
            self.redirect |= a.get("http-equiv", "").lower() == "refresh"

    def handle_data(self, data):
        if self._in == "title":
            self.title += data.strip()
            self._in = None


def check_page(html, noindex):
    page = Page()
    page.feed(html)
    if page.redirect:  # old address sent to a new page
        return page.errors
    if not page.title:
        page.errors.append("has no title")
    if not page.meta.get("description"):
        page.errors.append("has no description")
    if page.h1 != 1:
        page.errors.append(f"has {page.h1} h1")
    if ("noindex" in page.meta.get("robots", "")) != noindex:
        page.errors.append(f"has robots={page.meta.get('robots')!r}")
    return page.errors


def main():
    folder, noindex = Path(sys.argv[1]), "--noindex" in sys.argv[2:]
    pages = sorted(folder.rglob("*.html"))
    errors = [f"{p}: {e}" for p in pages if p.name != "404.html" for e in check_page(p.read_text(), noindex)]
    errors += [f"{p}: loads {u}" for p in folder.rglob("*.css") for u in CSS_REMOTE.findall(p.read_text())]
    print("\n".join(errors) or f"{folder}: {len(pages)} pages checked")
    sys.exit(bool(errors) or not pages)


if __name__ == "__main__":
    main()
