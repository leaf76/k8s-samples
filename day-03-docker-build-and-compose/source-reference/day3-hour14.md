# day3-hour14

Source file: `../k8s-course-site/src/slides/docker-day2/content/day3-hour14.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D3H14-B01 · 題目

- Block type: `config`
- Source lines: `36-46`

### Original lesson block

```nginx
server {
    listen 80;

    location / {
        proxy_pass http://api:5678;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

## D3H14-B02 · 題目

- Block type: `command`
- Source lines: `49-55`

### Original lesson block

```bash
docker compose up -d
docker compose ps               # 三個服務都 Up
curl http://localhost:8080      # → hello from api
docker compose exec db psql -U postgres -c "SELECT 1;"
docker compose down
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

## D3H14-B03 · 練習一：參考答案

- Block type: `config`
- Source lines: `61-92`

### Original lesson block

```yaml
services:
  nginx:
    image: nginx:alpine
    ports:
      - "8080:80"
    volumes:
      - ./nginx/default.conf:/etc/nginx/conf.d/default.conf:ro
    depends_on:
      - api
    restart: unless-stopped

  api:
    image: hashicorp/http-echo:1.0.0
    command: ["-text=hello from api", "-listen=:5678"]
    depends_on:
      - db
    restart: unless-stopped

  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_PASSWORD: <set-locally>
    volumes:
      - db-data:/var/lib/postgresql/data
    ports:
      - "5432:5432"
    restart: unless-stopped

volumes:
  db-data:
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

_Security note: credentials in this block were replaced with placeholders for local use._

## D3H14-B04 · 練習一：參考答案

- Block type: `command`
- Source lines: `95-101`

### Original lesson block

```bash
docker compose up -d
docker compose ps
curl http://localhost:8080      # → hello from api
docker compose exec db psql -U postgres -c "SELECT 1;"
docker compose down
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

## D3H14-B05 · 練習二：參考答案

- Block type: `command`
- Source lines: `131-135`

### Original lesson block

```bash
POSTGRES_USER=appuser
POSTGRES_PASSWORD=<set-locally>
POSTGRES_DB=myapp
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

_Security note: credentials in this block were replaced with placeholders for local use._

## D3H14-B06 · 練習二：參考答案

- Block type: `command`
- Source lines: `138-142`

### Original lesson block

```bash
POSTGRES_USER=your_username
POSTGRES_PASSWORD=<set-locally>
POSTGRES_DB=your_database
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

_Security note: credentials in this block were replaced with placeholders for local use._

## D3H14-B07 · 練習二：參考答案

- Block type: `config`
- Source lines: `145-155`

### Original lesson block

```nginx
server {
    listen 80;

    location / {
        proxy_pass http://api:5678;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

## D3H14-B08 · 練習二：參考答案

- Block type: `config`
- Source lines: `158-208`

### Original lesson block

```yaml
services:
  nginx:
    image: nginx:alpine
    ports:
      - "8080:80"
    volumes:
      - ./nginx/default.conf:/etc/nginx/conf.d/default.conf:ro
    depends_on:
      api:
        condition: service_started
    networks:
      - frontend-net
    restart: unless-stopped

  api:
    image: hashicorp/http-echo:1.0.0
    command: ["-text=hello from api", "-listen=:5678"]
    depends_on:
      db:
        condition: service_healthy
    networks:
      - frontend-net
      - backend-net
    restart: unless-stopped

  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: ${POSTGRES_USER}
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
      POSTGRES_DB: ${POSTGRES_DB}
    volumes:
      - db-data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${POSTGRES_USER}"]
      interval: 5s
      timeout: 3s
      retries: 5
      start_period: 10s
    networks:
      - backend-net
    restart: unless-stopped

networks:
  frontend-net:
  backend-net:

volumes:
  db-data:
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

## D3H14-B09 · 練習二：參考答案

- Block type: `command`
- Source lines: `211-218`

### Original lesson block

```bash
docker compose up -d
docker compose ps                                   # db 顯示 (healthy)
curl http://localhost:8080                          # → hello from api
docker network inspect $(basename "$PWD")_frontend-net
docker network inspect $(basename "$PWD")_backend-net
docker compose down
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

## D3H14-B10 · 題目

- Block type: `config`
- Source lines: `228-261`

### Original lesson block

```yaml
services:
  web:
    image: nginx
    container_name: my-web
    ports:
      - "80:80"
    depends_on:
      - api
    networks:
      - frontend

  api:
    build: .
    ports:
      - "3000:3000"
    environment:
      DB_HOST: localhost
      DB_PASSWORD: <set-locally>
    networks:
      - frontend
      - backend

  db:
    image: mysql
    volumes:
      - ./data:/var/lib/mysql
    networks:
      - backend

networks:
  frontend:
  backend:
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

_Security note: credentials in this block were replaced with placeholders for local use._

## D3H14-B11 · 練習三：參考答案

- Block type: `config`
- Source lines: `283-335`

### Original lesson block

```yaml
services:
  web:
    image: nginx:alpine
    container_name: my-web
    ports:
      - "80:80"
    depends_on:
      api:
        condition: service_started
    networks:
      - frontend
    restart: unless-stopped

  api:
    build: .
    ports:
      - "3000:3000"
    environment:
      DB_HOST: db
      DB_PASSWORD: ${DB_PASSWORD}
    depends_on:
      db:
        condition: service_healthy
    networks:
      - frontend
      - backend
    restart: unless-stopped

  db:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: ${MYSQL_ROOT_PASSWORD}
      MYSQL_DATABASE: ${MYSQL_DATABASE}
    volumes:
      - db-data:/var/lib/mysql
    healthcheck:
      test: ["CMD", "mysqladmin", "ping", "-h", "localhost"]
      interval: 5s
      timeout: 3s
      retries: 5
      start_period: 30s
    networks:
      - backend
    restart: unless-stopped

networks:
  frontend:
  backend:

volumes:
  db-data:
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

## D3H14-B12 · 練習三：參考答案

- Block type: `command`
- Source lines: `338-342`

### Original lesson block

```bash
DB_PASSWORD=<set-locally>
MYSQL_ROOT_PASSWORD=<set-locally>
MYSQL_DATABASE=myapp
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)

_Security note: credentials in this block were replaced with placeholders for local use._

## D3H14-B13 · Docker 完整工作流程

- Block type: `text`
- Source lines: `373-381`

### Original lesson block

```text
Dockerfile + 原始碼 + .dockerignore
        ↓ docker build
      Image（映像檔）
        ↓ docker push          ↓ docker run
    Registry（Hub/ECR）       Container（容器）

compose.yaml → docker compose up → 多個 Container + Network + Volume
```

### Repo-safe mapping

- D3H14_C01: `labs/day3-hour14/01-compose-practice-stack` (Compose practice stack)
