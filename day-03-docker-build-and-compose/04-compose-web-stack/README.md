# Compose Web Stack

Use this sample for the Day 3 Docker Compose lesson.

## Files

- `compose.yaml`: shared base services, networks, and volume definitions
- `compose.override.yaml`: development-time ports and bind mounts
- `compose.prod.yaml`: production-oriented restart and logging settings
- `.env.example`: placeholder values for local secrets
- `api/`: small Node.js API built by Compose
- `html/` and `nginx/default.conf`: static frontend and reverse-proxy config

## Suggested commands

```bash
cp .env.example .env
docker compose config
docker compose up -d
docker compose ps
curl http://localhost:8080
curl http://localhost:8080/api/health
docker compose down
```

## Practice goals

- Review how `services`, `volumes`, and `networks` map to `docker run` flags
- Compare the base, override, and prod files with `docker compose config`
- Observe that service names such as `api` and `db` act as hostnames on shared networks
