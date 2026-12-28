# Mirador Multi User website

The public website of [Mirador Multi User](https://github.com/TETRAS-IIIF/mirador-multi-user) (MMU), built with [Hugo](https://gohugo.io/) and the [Hextra](https://github.com/imfing/hextra) theme.

It is meant to replace the current site at https://www.mirador-multi-user.com/. Until then, the `main` branch is published as a preview, hidden from search engines, at https://tetras-iiif.github.io/website/.

## Work on it

You need Docker, and [just](https://github.com/casey/just) for the short commands.

```bash
just serve   # http://localhost:1313, reloads while you edit
just check   # builds the site and checks it, as the CI does
```

## Where things are

| Path | What it is |
|---|---|
| `content/` | The pages, in Markdown |
| `hugo.yaml` | Address, menu, settings |
| `hugo.preview.yaml` | What differs in the preview |
| `data/footer.yaml` | Footer links |
| `assets/css/custom.css` | Colours and the few styles added to the theme |
| `assets/images/` | Images used by the pages |
| `static/` | Files copied as they are: logo, icons |
| `layouts/` | Parts of the theme replaced or added |
| `compose.yaml`, `go.mod` | Versions of Hugo, the link checker and the theme |

## Rules

`just check` refuses:

- unfinished text (`TODO`, "lorem ipsum");
- broken links inside the site, and links that go nowhere;
- anything loaded from another site (fonts, scripts, images): the site sets no cookie and needs no consent banner;
- a page without a description, or an image without a text alternative.

Links to other sites are not checked.

Inside `hero-button` and `feature-card`, write links to this site without the first slash (`features/`, not `/features/`): with it, they break in the preview.
