# Caddy con il provider DNS Cloudflare, per ACME DNS-01 su nomi che non
# possono stare dietro il proxy Cloudflare (es. sottodomini di secondo livello).
FROM caddy:2-builder-alpine AS builder
RUN xcaddy build --with github.com/caddy-dns/cloudflare

FROM caddy:2-alpine
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
RUN caddy version
