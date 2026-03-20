# Multiple Nginx sites on different ports

Source blocks: D2H6-B10, D2H6-B11

## Execution intent

Start multiple Nginx containers with different bind mounts and port mappings.

## Differences from source

- The repo provides both site trees in advance; the original lesson creates them live.

## Key files

- `docker-demo/site-a/index.html`
- `docker-demo/site-b/index.html`
