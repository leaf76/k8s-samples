# docker-demo static site bind mount

Source blocks: D2H6-B05, D2H6-B06

## Execution intent

Run Nginx and bind-mount `docker-demo/html` into `/usr/share/nginx/html`.

## Differences from source

- The repo provides ready-made HTML files instead of using inline `echo` commands only.

## Key files

- `docker-demo/html/index.html`
- `docker-demo/html/about.html`
- `docker-demo/html/contact.html`
