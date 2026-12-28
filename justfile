# Run `just` to list the commands. They only need Docker.
export HOST_UID := `id -u`
export HOST_GID := `id -g`

[private]
default:
    @just --list --unsorted

# Start the site as set in .env (in production: `just up --build -d`)
up *args:
    docker compose up {{ args }}

# Stop it
down:
    docker compose down

# Follow its logs
logs:
    docker compose logs -f

# Production: get the latest version, build it, then replace the running one
update_prod:
    git pull --ff-only
    docker compose build --pull
    docker compose up -d --wait

# Build the site in public/ and the preview in public-preview/, then check them
check:
    scripts/check.sh

# Build the production image, start it for a moment and check its answers
check-image:
    scripts/check-image.sh

# Move to another version of the theme, for example: just theme v0.13.0
theme version:
    docker compose -f tools.yml run --rm --build hugo mod get github.com/imfing/hextra@{{ version }}
    docker compose -f tools.yml run --rm hugo mod tidy
