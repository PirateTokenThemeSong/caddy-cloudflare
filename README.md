# caddy-cloudflare

Immagine `caddy:2-alpine` + [caddy-dns/cloudflare](https://github.com/caddy-dns/cloudflare),
buildata nativamente su arm64 (Raspberry Pi) e pubblicata su GHCR come
`ghcr.io/piratetokenthemesong/caddy-cloudflare:main`.

Serve per ACME DNS-01 (`tls { dns cloudflare ... }`) quando l'hostname non può
passare dal proxy Cloudflare, che presenterebbe solo certificati propri.
