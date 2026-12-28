# Run `just` to list the commands. They only need Docker.
export HOST_UID := `id -u`
export HOST_GID := `id -g`

[private]
default:
    @just --list --unsorted

# Show the site while you edit, on http://localhost:1313 (PORT=8080 just serve for another port)
serve:
    docker compose run --rm --service-ports hugo

# Build the site in public/ and the preview in public-preview/, then check them
check:
    scripts/check.sh

# Move to another version of the theme, for example: just theme v0.13.0
theme version:
    docker compose run --rm hugo mod get github.com/imfing/hextra@{{ version }}
    docker compose run --rm hugo mod tidy
