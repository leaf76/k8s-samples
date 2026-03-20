# System inspection mock paths

Source blocks: D1A-B04, D1A-B05, D1A-B06, D1A-B07

## Execution intent

Read mock `/etc`, `/var/log`, and `/app` data with `cat`, `less`, `wc`, and `grep` style commands.

## Differences from source

- Real system paths are replaced by `mock-root/` to avoid touching the host system.

## Key files

- `mock-root/etc`
- `mock-root/var/log`
- `mock-root/app`
