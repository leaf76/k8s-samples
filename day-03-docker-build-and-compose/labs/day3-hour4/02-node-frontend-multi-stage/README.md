# Node frontend multi-stage sample

Sample hour: `day3-hour4`
Course hour: `Hour 11`

Source blocks: D3H11-B09

## Execution intent

Build a small frontend bundle with Vite and serve the static output from an unprivileged Nginx runtime image.

## Validation commands

```bash
docker build -t day3-node-frontend .
docker run -d --name day3-node-frontend -p 8080:8080 day3-node-frontend
curl http://localhost:8080
docker run --rm day3-node-frontend id
docker rm -f day3-node-frontend
```

## Expected outcomes

- The image builds in two stages.
- The runtime container serves the generated `dist/` files.
- `docker run --rm day3-node-frontend id` shows a non-root user from the unprivileged Nginx image.

## Differences from source

- The repo uses `nginxinc/nginx-unprivileged` so the runtime stays non-root by default.
- The frontend is a minimal Vite sample instead of a framework-specific app.

## Key files

- `Dockerfile`
- `.dockerignore`
- `package.json`
- `src/main.js`
