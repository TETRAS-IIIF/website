#!/usr/bin/env bash
# Builds the site and its preview, then checks both. Also run by the CI.
#   public/                   the site, for www.mirador-multi-user.com
#   public-preview/website/   the same, for the GitHub Pages preview
set -euo pipefail
cd "$(dirname "$0")/.."
HOST_UID=$(id -u) HOST_GID=$(id -g)
export HOST_UID HOST_GID

if grep -rnwE 'TODO|FIXME|TBD|[Ll]orem ipsum' content data i18n hugo.yaml; then
  echo "Unfinished text above." >&2
  exit 1
fi

rm -rf public public-preview
hugo() { docker compose run --rm --quiet-pull hugo --minify --panicOnWarning "$@"; }
hugo
hugo --config hugo.yaml,hugo.preview.yaml --destination public-preview/website

python3 -I scripts/check_html.py public
python3 -I scripts/check_html.py public-preview/website --noindex

links() {
  docker compose run --rm --quiet-pull lychee --offline --no-progress --include-fragments \
    --index-files index.html --root-dir "/site/$1" "/site/$2/**/*.html"
}
links public public
links public-preview public-preview/website
