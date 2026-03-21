# day3-hour5

Source file: `../k8s-course-site/src/slides/docker-day2/content/day3-hour12.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

Sample hour: `day3-hour5`
Course hour: `Hour 12`

## Schedule-aligned supplements

The following labs align with the Hour 12 expectations in `../k8s-course-site/src/slides/docker-day2/content/course-schedule.md`.
They are runnable supplements for the schedule, not direct block mappings from `day3-hour12.md`.

- `labs/day3-hour5/02-node-typescript-production` (Node.js + TypeScript production Dockerfile)
- `labs/day3-hour5/03-springboot-production` (Spring Boot production Dockerfile)

## D3H12-B01 · 提示

- Block type: `config`
- Source lines: `35-46`

### Original lesson block

```json
{
  "name": "hello-api",
  "private": true,
  "scripts": {
    "start": "node server.js"
  },
  "dependencies": {
    "express": "^4.21.2"
  }
}
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)

## D3H12-B02 · 提示

- Block type: `code`
- Source lines: `50-67`

### Original lesson block

```js
const express = require('express');

const app = express();
const port = 3000;

app.get('/', (_req, res) => {
  res.json({ message: 'Hello Docker!' });
});

app.get('/health', (_req, res) => {
  res.json({ status: 'ok' });
});

app.listen(port, () => {
  console.log(`Server on port ${port}`);
});
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)

## D3H12-B03 · 練習一：參考答案

- Block type: `dockerfile`
- Source lines: `75-83`

### Original lesson block

```dockerfile
FROM node:20-slim
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY server.js .
EXPOSE 3000
CMD ["node", "server.js"]
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)

## D3H12-B04 · 練習一：參考答案

- Block type: `command`
- Source lines: `87-93`

### Original lesson block

```bash
docker build -t hello-api .
docker run -d -p 3000:3000 --name test hello-api
curl http://localhost:3000/
curl http://localhost:3000/health
docker rm -f test
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)

## D3H12-B05 · 練習二：參考答案

- Block type: `text`
- Source lines: `126-133`

### Original lesson block

```text
node_modules
.git
.env
*.md
Dockerfile
.dockerignore
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)

## D3H12-B06 · 練習二：參考答案

- Block type: `dockerfile`
- Source lines: `137-159`

### Original lesson block

```dockerfile
# Dependency stage
FROM node:20-alpine AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev

# Runtime stage
FROM node:20-alpine
LABEL org.opencontainers.image.title="hello-api"
RUN apk add --no-cache dumb-init wget
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY package.json package-lock.json ./
COPY server.js .
RUN chown -R node:node /app
USER node
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
  CMD wget -qO- http://localhost:3000/health || exit 1
ENTRYPOINT ["dumb-init", "--"]
CMD ["node", "server.js"]
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)

## D3H12-B07 · 練習二：參考答案

- Block type: `command`
- Source lines: `163-170`

### Original lesson block

```bash
docker build -t hello-api:prod .
docker run -d -p 3000:3000 --name test hello-api:prod
docker exec test whoami          # → node
docker ps                        # → (healthy)
docker images hello-api:prod     # → < 200MB
docker rm -f test
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)

## D3H12-B08 · 題目

- Block type: `dockerfile`
- Source lines: `180-187`

### Original lesson block

```dockerfile
FROM node
COPY . .
RUN npm install
ENV NODE_ENV=development
EXPOSE 3000
CMD node server.js
```

### Repo-safe mapping

- reference-only

## D3H12-B09 · 練習三：參考答案

- Block type: `dockerfile`
- Source lines: `210-225`

### Original lesson block

```dockerfile
FROM node:20-alpine
RUN apk add --no-cache dumb-init wget
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY server.js .
RUN chown -R node:node /app
USER node
ENV NODE_ENV=production
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://localhost:3000/health || exit 1
ENTRYPOINT ["dumb-init", "--"]
CMD ["node", "server.js"]
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)

## D3H12-B10 · 練習三：參考答案

- Block type: `text`
- Source lines: `229-234`

### Original lesson block

```text
node_modules
.git
.env
*.md
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)
