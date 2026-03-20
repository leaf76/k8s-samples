# day3-hour13

Source file: `../k8s-course-site/src/slides/docker-day2/content/day3-hour13.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D3H13-B01 · 一、為什麼需要 Docker Compose（8 分鐘）

- Block type: `text`
- Source lines: `11-16`

### Original lesson block

```text
Nginx（前端 / 反向代理）
  └─▶ Node.js API（後端）
        ├─▶ MySQL（資料庫）
        └─▶ Redis（快取）
```

### Repo-safe mapping

- reference-only

## D3H13-B02 · 一、為什麼需要 Docker Compose（8 分鐘）

- Block type: `command`
- Source lines: `26-29`

### Original lesson block

```bash
docker compose up -d    # 全部啟動
docker compose down     # 全部停止並清理
```

### Repo-safe mapping

- reference-only

## D3H13-B03 · 二、compose.yaml 基本結構（10 分鐘）

- Block type: `config`
- Source lines: `58-64`

### Original lesson block

```yaml
services:
  web:
    image: nginx:alpine
    ports:
      - "8080:80"
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B04 · 二、compose.yaml 基本結構（10 分鐘）

- Block type: `config`
- Source lines: `70-93`

### Original lesson block

```yaml
services:
  web:
    image: nginx:alpine
    ports:
      - "8080:80"
    volumes:
      - ./html:/usr/share/nginx/html:ro
    restart: unless-stopped

  db:
    image: mysql:8
    environment:
      MYSQL_ROOT_PASSWORD: <set-locally>
      MYSQL_DATABASE: myapp
    volumes:
      - db-data:/var/lib/mysql
    ports:
      - "3306:3306"
    restart: unless-stopped

volumes:
  db-data:
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B05 · 二、compose.yaml 基本結構（10 分鐘）

- Block type: `config`
- Source lines: `97-104`

### Original lesson block

```yaml
services:    # 定義服務（容器），必填
  ...
volumes:     # 定義具名 Volume
  ...
networks:    # 定義自訂網路（可選）
  ...
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B06 · 三種設定方式

- Block type: `config`
- Source lines: `144-158`

### Original lesson block

```yaml
# 方式一：直接寫（適合非敏感設定）
environment:
  MYSQL_ROOT_PASSWORD: <set-locally>

# 方式二：引用外部 .env 檔案
env_file:
  - .env

# 方式三：${} 變數替換（含預設值語法）
environment:
  MYSQL_ROOT_PASSWORD: ${MYSQL_ROOT_PASSWORD}
ports:
  - "${DB_PORT:-3306}:3306"   # 未設定時預設 3306
```

### Repo-safe mapping

- reference-only

## D3H13-B07 · 安全最佳實踐

- Block type: `command`
- Source lines: `170-176`

### Original lesson block

```bash
# .gitignore
.env

# 提供範本供團隊參考（可 commit）
cp .env.example .env
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B08 · 網路隔離（縱深防禦）

- Block type: `config`
- Source lines: `188-209`

### Original lesson block

```yaml
services:
  nginx:
    image: nginx:alpine
    networks:
      - frontend-net

  api:
    image: node:20-slim
    networks:
      - frontend-net   # 能連 nginx
      - backend-net    # 能連 db

  db:
    image: mysql:8.0
    networks:
      - backend-net    # nginx 連不到！

networks:
  frontend-net:
  backend-net:
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B09 · 問題：容器啟動 ≠ 服務就緒

- Block type: `text`
- Source lines: `219-223`

### Original lesson block

```text
0s  → db 容器啟動
1s  → api 容器啟動（depends_on 條件滿足）
2s  → api 嘗試連線 db → 失敗！MySQL 還在初始化
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B10 · 正確解法

- Block type: `config`
- Source lines: `227-242`

### Original lesson block

```yaml
services:
  api:
    depends_on:
      db:
        condition: service_healthy

  db:
    image: mysql:8.0
    healthcheck:
      test: ["CMD", "mysqladmin", "ping", "-h", "localhost", "-u", "root", "-p$MYSQL_ROOT_PASSWORD"]
      interval: 5s
      timeout: 3s
      retries: 10
      start_period: 30s
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

_Security note: credentials in this block were replaced with placeholders for local use._

## D3H13-B11 · 在 Compose 裡 build 自己的 Dockerfile

- Block type: `config`
- Source lines: `260-268`

### Original lesson block

```yaml
services:
  api:
    build:
      context: ./backend
      dockerfile: Dockerfile
    ports:
      - "3000:3000"
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B12 · Build 相關指令

- Block type: `command`
- Source lines: `272-277`

### Original lesson block

```bash
docker compose build              # 只 build，不啟動
docker compose up -d              # build 並啟動（已有映像檔時不重 build）
docker compose up -d --build      # 強制重新 build（改程式碼必用）
docker compose build api          # 只 build 特定服務
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B13 · 開發模式（Volume 掛載 + hot reload）

- Block type: `config`
- Source lines: `281-288`

### Original lesson block

```yaml
services:
  api:
    build:
      context: ./backend
    volumes:
      - ./backend/src:/app/src   # 本機改動即時同步到容器
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B14 · 進階 build 選項

- Block type: `config`
- Source lines: `292-299`

### Original lesson block

```yaml
build:
  context: ./backend
  dockerfile: Dockerfile.dev
  args:
    NODE_VERSION: "20"
  target: development            # 指定 multi-stage 的 target stage
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B15 · 七、其他實用設定（5 分鐘）

- Block type: `config`
- Source lines: `316-325`

### Original lesson block

```yaml
deploy:
  resources:
    limits:
      cpus: '0.50'
      memory: 512M
    reservations:
      cpus: '0.25'
      memory: 256M
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B16 · 七、其他實用設定（5 分鐘）

- Block type: `config`
- Source lines: `329-337`

### Original lesson block

```yaml
services:
  web:
    image: nginx:alpine
  adminer:
    image: adminer
    profiles:
      - debug
```

### Repo-safe mapping

- reference-only

## D3H13-B17 · 七、其他實用設定（5 分鐘）

- Block type: `command`
- Source lines: `339-342`

### Original lesson block

```bash
docker compose up -d                    # 只啟動 web
docker compose --profile debug up -d    # 也啟動 adminer
```

### Repo-safe mapping

- reference-only

## D3H13-B18 · 七、其他實用設定（5 分鐘）

- Block type: `config`
- Source lines: `346-352`

### Original lesson block

```yaml
logging:
  driver: json-file
  options:
    max-size: "10m"    # 每個日誌檔案最大 10 MB
    max-file: "3"      # 最多保留 3 個檔案
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B19 · 八、docker compose 常用指令（5 分鐘）

- Block type: `command`
- Source lines: `362-374`

### Original lesson block

```bash
docker compose up -d              # 背景啟動所有服務（最常用）
docker compose down               # 停止並刪除容器和網路（Volume 保留）
docker compose down -v            # 連 Volume 一起刪（⚠️ 資料不可恢復！）
docker compose ps                 # 查看服務狀態
docker compose logs -f            # 追蹤所有服務日誌
docker compose logs -f db         # 追蹤特定服務日誌
docker compose exec web bash      # 進入容器執行指令
docker compose stop               # 停止（不刪除容器）
docker compose start              # 啟動已停止的容器
docker compose restart web        # 重啟（可指定單一服務）
docker compose config             # 驗證並顯示合併後的完整設定
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B20 · 多檔案合併機制

- Block type: `text`
- Source lines: `408-412`

### Original lesson block

```text
compose.yaml           → 所有環境共用的基礎設定
compose.override.yaml  → 開發環境專用（自動載入）
compose.prod.yaml      → 生產環境專用（手動指定）
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B21 · 多檔案合併機制

- Block type: `config`
- Source lines: `415-423`

### Original lesson block

```yaml
services:
  web:
    image: myapp:latest
    ports:
      - "80:3000"
    environment:
      NODE_ENV: production
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B22 · 多檔案合併機制

- Block type: `config`
- Source lines: `426-438`

### Original lesson block

```yaml
services:
  web:
    build: .
    ports:
      - "3000:3000"
    environment:
      NODE_ENV: development
      DEBUG: "true"
    volumes:
      - .:/app
      - /app/node_modules
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B23 · 多檔案合併機制

- Block type: `config`
- Source lines: `441-455`

### Original lesson block

```yaml
services:
  web:
    restart: always
    deploy:
      resources:
        limits:
          cpus: "2.0"
          memory: 1G
    logging:
      driver: json-file
      options:
        max-size: "10m"
        max-file: "3"
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

## D3H13-B24 · 驗證設定

- Block type: `command`
- Source lines: `464-467`

### Original lesson block

```bash
docker compose config                                          # 展開所有變數
docker compose -f compose.yaml -f compose.prod.yaml config     # 驗證指定組合
```

### Repo-safe mapping

- D3H13_C01: `labs/day3-hour13/01-compose-web-stack` (Compose multi-service web stack)

