# MySQL named volume with docker run

Sample hour: `day3-hour1`
Course hour: `Hour 8`

Source blocks: D3H8-B02, D3H8-B03, D3H8-B04, D3H8-B05, D3H8-B07, D3H8-B08, D3H8-B10, D3H8-B11, D3H8-B12, D3H8-B13

## Execution intent

Follow the original Day 3 flow with `docker volume create` and `docker run`, then inspect and back up the named volume.

## Repo-safe variant

1. Copy `.env.example` to `.env` locally.
2. Export local values before running the commands:
   `export MYSQL_ROOT_PASSWORD=...`
   `export MYSQL_DATABASE=school`
3. Use the commands from `../../source-reference/day3-hour1.md` with those environment variables.

## Differences from source

- The previous Compose-first version was removed to match the original teaching order.
- Passwords are placeholders only; do not commit a real `.env` file.

## Key files

- `.env.example`
- `backup/school-backup.sql`
