# Hugo, for the development server and the checks. Its version is only written here.
FROM ghcr.io/gohugoio/hugo:v0.173.2 AS hugo

# The built site
FROM hugo AS build
ARG BASE_URL=https://www.mirador-multi-user.com/
ARG NOINDEX=false
COPY --chown=hugo:hugo . .
RUN config=hugo.yaml; \
    if [ "$NOINDEX" = true ]; then config=hugo.yaml,hugo.preview.yaml; fi; \
    hugo --minify --panicOnWarning --config "$config" --baseURL "$BASE_URL"

# What runs in production: static files behind a small web server
FROM caddy:2.11.9
COPY Caddyfile /etc/caddy/Caddyfile
COPY --from=build /project/public /srv
EXPOSE 8080
