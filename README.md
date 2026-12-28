# Mirador Multi User website

The public website of [Mirador Multi User](https://github.com/TETRAS-IIIF/mirador-multi-user) (MMU), built with [Hugo](https://gohugo.io/) and the [Hextra](https://github.com/imfing/hextra) theme.

It is meant to replace the current site at https://www.mirador-multi-user.com/. Until then, the `main` branch is published as a preview, hidden from search engines, at https://tetras-iiif.github.io/website/.

## Work on it

You need Docker, and [just](https://github.com/casey/just) for the short commands.

```bash
cp .env.dev.sample .env
just up      # http://localhost:1313, reloads while you edit
just check   # builds the site and checks it, as the CI does
```

## Deploy it

Production is one container: the built pages, served by Caddy, behind the server's Traefik. No database, nothing to back up besides `.env`.

**Needed on the server:** Docker, `just`, and the same Traefik as MMU: a Docker network named `traefik`, the `web` and `websecure` entrypoints, and a certificate resolver named `myresolver`. The address must already point to the server.

```bash
git clone https://github.com/TETRAS-IIIF/website.git
cd website
cp .env.prod.sample .env
```

In `.env`, set `HOST` to the address of the site, and check that no other site on the server uses the same `NAME`. Then:

```bash
just up --build -d
```

Without Traefik, use the other `COMPOSE_FILE` line of `.env`: the site then answers on `127.0.0.1:1313`, for a web server on the same machine that handles HTTPS.

### Update

```bash
just update_prod
```

The running version stays online while the new one is built, and stays if the build fails.

### Go back to a previous version

```bash
git checkout <commit>
just up --build -d
```

Run `git switch main` before the next update.

### Replace the WordPress site

1. Deploy on a test address first, with `HOST=<test address>` and `NOINDEX=true`, and check it.
2. Stop WordPress from answering on `www.mirador-multi-user.com`. Two sites with the same address behind one Traefik would compete.
3. Set `HOST=www.mirador-multi-user.com` and `NOINDEX=false`, then `just up --build -d`.

To go back, run `just down` and start WordPress again.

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
| `Dockerfile`, `tools.yml`, `go.mod` | Versions of Hugo and Caddy, the link checker, the theme |
| `docker-compose.yml`, `dev.yml`, `port.yml`, `traefik.yml` | How it runs: `COMPOSE_FILE` in `.env` lists the ones to use |
| `Caddyfile` | The web server in production: compression, caching, error page |

## Rules

`just check` refuses:

- unfinished text (`TODO`, "lorem ipsum");
- broken links inside the site, and links that go nowhere;
- anything loaded from another site (fonts, scripts, images): the site sets no cookie and needs no consent banner;
- a page without a description, or an image without a text alternative.

Links to other sites are not checked.

`just check-image` builds the production image and checks what it answers.

Inside `hero-button` and `feature-card`, write links to this site without the first slash (`features/`, not `/features/`): with it, they break in the preview.

## Documentation and pricing

- `content/docs/` is the documentation, one page per subject. The side menu follows `weight`. Names of buttons are in bold, as MMU shows them: check them in the app when it changes.
- `content/pricing.md` is the pricing page. The plans, prices and limits are in `data/plans.yaml` only; `{{< plans >}}` shows the cards and `{{< plans-table >}}` the comparison. The file says what it must match in MMU.

## Features pages

`content/features/` has an overview, one page per feature and one page per audience. The side menu follows `weight`. They use these blocks:

| Block | What it does |
|---|---|
| `{{< screenshot src="workspace.webp" alt="…" caption="…" >}}` | A picture from `assets/images/app/`. The build fails without a text alternative |
| `{{< cta title="…" text="…" >}}` | The "Start for free" and "Talk to us" buttons. The addresses are in `hugo.yaml` |
| `{{< numbered >}}` | Numbered steps, one `###` heading each |

The screenshots show example data, made for them on a local MMU, with public domain manuscripts from the Wellcome Collection.
