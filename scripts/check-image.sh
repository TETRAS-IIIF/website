#!/usr/bin/env bash
# Builds the production image for a test address, starts it on a local port and checks
# its answers. Also run by the CI. Uses its own container, not the one of .env.
set -euo pipefail
cd "$(dirname "$0")/.."
export HTTP_PROTOCOL=https HOST=test.example.org NOINDEX=true RESTART=no PORT="${PORT:-18080}"
compose() { docker compose -p mmu-website-check -f docker-compose.yml -f port.yml "$@"; }
trap 'compose down --rmi local >/dev/null 2>&1' EXIT

compose up --build --quiet-build --wait -d

site="http://127.0.0.1:$PORT"
expect() { # what, expected, actual
  if [[ "$3" != *"$2"* ]]; then
    echo "$1: expected \"$2\", got \"$3\"" >&2
    exit 1
  fi
  echo "ok: $1"
}
code() { curl -s -o /dev/null -w '%{http_code}' "$site$1"; }
header() { curl -sI "$site$1" | grep -i "^$2:" || true; }

home=$(curl -s "$site/")
css=$(grep -oE '/css/compiled/main\.min\.[0-9a-f]{64}\.css' <<<"$home" | head -1)
expect "home page" 200 "$(code /)"
expect "a page" 200 "$(code /features/)"
expect "unknown page" 404 "$(code /no-such-page/)"
expect "unknown page shows the site" "Mirador Multi User" "$(curl -s "$site/no-such-page/")"
expect "address in the pages" "https://test.example.org/" "$home"
expect "test address hidden from search engines" "noindex" "$home"
expect "styles kept by browsers" "immutable" "$(header "$css" cache-control)"
expect "pages refreshed" "max-age=300" "$(header / cache-control)"
expect "nosniff" "nosniff" "$(header / x-content-type-options)"
expect "no settings file served" 404 "$(code /.env)"
