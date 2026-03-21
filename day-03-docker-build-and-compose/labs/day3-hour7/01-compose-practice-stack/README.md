# Compose practice stack

Sample hour: `day3-hour7`
Course hour: `Hour 14`

Source blocks: D3H14-B01, D3H14-B02, D3H14-B03, D3H14-B04, D3H14-B05, D3H14-B06, D3H14-B07, D3H14-B08, D3H14-B09, D3H14-B10, D3H14-B11, D3H14-B12, D3H14-B13

## Execution intent

Use one folder for all three practice exercises from the original Hour 14 lesson: a basic three-service stack, an upgraded `.env` plus healthcheck plus network-isolation stack, and a review-only broken Compose file.

## Exercise 1

```bash
export POSTGRES_PASSWORD=change-me
docker compose -f compose.exercise1.yaml up -d
docker compose -f compose.exercise1.yaml ps
curl http://localhost:8080
docker compose -f compose.exercise1.yaml exec db psql -U postgres -c "SELECT 1;"
docker compose -f compose.exercise1.yaml down -v
```

## Exercise 2

```bash
cp .env.example .env
docker compose up -d
docker compose ps
curl http://localhost:8080
docker network inspect "$(basename "$PWD")_frontend-net"
docker network inspect "$(basename "$PWD")_backend-net"
docker compose down -v
```

Expected outcomes:

- `db` becomes healthy.
- `nginx` and `api` share `frontend-net`.
- `api` and `db` share `backend-net`.
- Secrets live in `.env`, not in `compose.yaml`.

## Exercise 3 review targets

Review `compose.review-broken.yaml` and find these five issues:

1. `nginx` uses an unpinned image tag.
2. `container_name` reduces Compose portability and scaling flexibility.
3. `nginx` publishes host port `80`, which is inconsistent with the lab and more likely to collide locally.
4. `api` publishes its internal port to the host even though only `nginx` should be public.
5. `db` hardcodes `POSTGRES_PASSWORD` instead of sourcing it from environment variables.

Compare the fixes against `compose.yaml` and `compose.exercise1.yaml`.

## Differences from source

- The runnable stack stays on `nginx + http-echo + postgres` for both exercises so the review file and the fixed files stay in one consistent folder.
- The review file is intentionally not the file you should run.

## Key files

- `compose.exercise1.yaml`
- `compose.yaml`
- `compose.review-broken.yaml`
- `.env.example`
- `nginx/default.conf`
