# Custom bridge networking and isolation with docker run

Sample hour: `day3-hour2`
Course hour: `Hour 9`

Source blocks: D3H9-B01, D3H9-B02, D3H9-B05, D3H9-B06, D3H9-B07, D3H9-B08, D3H9-B09, D3H9-B10, D3H9-B11, D3H9-B12, D3H9-B13, D3H9-B14, D3H9-B15, D3H9-B19, D3H9-B23, D3H9-B24, D3H9-B25, D3H9-B26

## Execution intent

Use `docker run` and custom bridge networks to demonstrate container-name DNS, network aliases, split frontend/backend traffic, and controlled port exposure.

## Repo-safe variant

1. Copy `.env.example` to `.env` locally if you want a scratch file for your values.
2. Export the values before running the commands:
   `export MYSQL_ROOT_PASSWORD=...`
   `export MYSQL_DATABASE=app`
3. Run every command from this folder so the relative bind mounts resolve correctly.

## Network setup

```bash
docker network create frontend-net
docker network create backend-net
docker network ls
```

## Start the three services

```bash
docker run -d \
  --name db \
  --hostname db \
  --network backend-net \
  --network-alias db \
  -e MYSQL_ROOT_PASSWORD="$MYSQL_ROOT_PASSWORD" \
  -e MYSQL_DATABASE="${MYSQL_DATABASE:-app}" \
  mysql:8.0

docker run -d \
  --name api \
  --hostname api \
  --network backend-net \
  --network-alias api.internal \
  -v "$PWD/api/server.py:/app/server.py:ro" \
  -w /app \
  python:3.12-alpine \
  python server.py

docker network connect frontend-net api

docker run -d \
  --name nginx \
  --hostname nginx \
  --network frontend-net \
  -p 8080:80 \
  -v "$PWD/nginx/default.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:1.27-alpine \
  sh -c "apk add --no-cache bind-tools >/dev/null && exec nginx -g 'daemon off;'"
```

## Validation flow

```bash
curl http://localhost:8080

docker exec api python -c "import socket; print(socket.gethostbyname('db'))"
docker exec nginx nslookup api.internal
docker exec nginx nslookup db || true

docker network inspect frontend-net --format '{{json .Containers}}'
docker network inspect backend-net --format '{{json .Containers}}'
docker port nginx
```

The expected result is:

- `curl http://localhost:8080` returns the JSON payload from the API container.
- `api` can resolve `db` because both are on `backend-net`.
- `nginx` can resolve `api.internal` but not `db`, proving the frontend/backend split.

## Connect and disconnect demo

```bash
docker run -d --name debug --network frontend-net alpine sleep 3600
docker network connect backend-net debug
docker exec debug ping -c 1 db
docker network disconnect backend-net debug
docker rm -f debug
```

## Cleanup

```bash
docker rm -f nginx api db
docker network rm frontend-net backend-net
```

## Differences from source

- The sample uses a tiny Python API instead of a prebuilt echo image so the DNS check can run inside the API container without extra tooling.
- Host and none networking remain reference-only topics in the lesson notes.

## Key files

- `.env.example`
- `api/server.py`
- `nginx/default.conf`
