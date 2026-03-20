# Custom Nginx config mount

Source blocks: D2H5-B12, D2H5-B13, D2H6-B07, D2H6-B08, D2H6-B09

## Execution intent

Copy or mount `default.conf`, then reload Nginx without recreating the container.

## Differences from source

- The repo already contains the extracted `default.conf` so students can focus on mounting and reload behavior.

## Key files

- `docker-demo/nginx/default.conf`
- `docker-demo/website/index.html`
