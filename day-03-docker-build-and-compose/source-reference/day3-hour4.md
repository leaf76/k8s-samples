# day3-hour4

Source file: `../k8s-course-site/src/slides/docker-day2/content/day3-hour11.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

Sample hour: `day3-hour4`
Course hour: `Hour 11`

## D3H11-B01 · Build Context 的陷阱

- Block type: `command`
- Source lines: `22-25`

### Original lesson block

```bash
docker build -t my-app .
# 這個「.」代表 Build Context——Docker 會把整個目錄打包送給 Docker Daemon
```

### Repo-safe mapping

- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B02 · Build Context 的陷阱

- Block type: `text`
- Source lines: `29-36`

### Original lesson block

```text
my-project/
├── src/              （2 MB）
├── node_modules/     （300 MB）
├── .git/             （150 MB）
├── .env              （含資料庫密碼！）
└── ...
```

### Repo-safe mapping

- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B03 · .dockerignore 語法

- Block type: `command`
- Source lines: `45-68`

### Original lesson block

```bash
# .dockerignore
.git
.gitignore
node_modules
__pycache__
*.pyc
.venv
.env
.env.local
.env.*.local
.vscode
.idea
*.md
tests/
coverage/
Dockerfile
docker-compose.yml
.dockerignore
.DS_Store
dist/
build/
*.log
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)
- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B04 · 法則一：合併 RUN 指令，減少 Layer

- Block type: `dockerfile`
- Source lines: `80-95`

### Original lesson block

```dockerfile
# ❌ 菜鳥寫法：6 個 RUN = 6 個 Layer，且有隱藏 Bug
RUN apt-get update
RUN apt-get install -y python3
RUN apt-get install -y curl
RUN apt-get clean

# ✅ 正確寫法：一個 RUN，一個 Layer
RUN apt-get update && apt-get install -y \
    curl \
    python3 \
    python3-pip \
    vim \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
```

### Repo-safe mapping

- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B05 · 法則二：善用 Build Cache——依賴先裝，程式碼後放

- Block type: `dockerfile`
- Source lines: `108-113`

### Original lesson block

```dockerfile
# ✅ Python 範例
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .           # 程式碼放最後
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)
- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B06 · 法則三：不要用 root 執行——安全性

- Block type: `dockerfile`
- Source lines: `117-123`

### Original lesson block

```dockerfile
# 先用 root 安裝套件，最後切換使用者
RUN groupadd -r appuser && useradd -r -g appuser appuser
RUN chown -R appuser:appuser /app
USER appuser        # USER 放在所有需要 root 的操作之後
CMD ["python", "app.py"]
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)
- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B07 · 法則四：清理暫存檔案——在同一個 RUN 裡

- Block type: `dockerfile`
- Source lines: `129-140`

### Original lesson block

```dockerfile
# ❌ 沒有用！前面 Layer 已凝固，刪除只是標記
RUN apt-get install -y python3
RUN rm -rf /var/lib/apt/lists/*

# ✅ 安裝與清理在同一個 RUN
RUN apt-get update && apt-get install -y python3 \
    && rm -rf /var/lib/apt/lists/*

# pip 加 --no-cache-dir
RUN pip install --no-cache-dir -r requirements.txt
```

### Repo-safe mapping

- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B08 · Multi-stage 語法

- Block type: `dockerfile`
- Source lines: `171-179`

### Original lesson block

```dockerfile
# 階段一：建構（施工）
FROM <build-image> AS builder
# ... 安裝依賴、編譯、打包 ...

# 階段二：運行（入住）
FROM <runtime-image>
COPY --from=builder /path/to/artifact /destination
```

### Repo-safe mapping

- D3H12_C01: `labs/day3-hour5/01-node-api-production` (Node production Dockerfile exercise answers)
- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B09 · 範例一：Node.js 前端應用

- Block type: `dockerfile`
- Source lines: `187-201`

### Original lesson block

```dockerfile
# ========== 階段一：建構 ==========
FROM node:20-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# ========== 階段二：運行 ==========
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

### Repo-safe mapping

- D3H11_C02: `labs/day3-hour4/02-node-frontend-multi-stage` (Node frontend multi-stage sample)

## D3H11-B10 · 範例二：Go 應用

- Block type: `dockerfile`
- Source lines: `217-231`

### Original lesson block

```dockerfile
# ========== 階段一：編譯 ==========
FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o main .

# ========== 階段二：運行 ==========
FROM scratch
COPY --from=builder /app/main /main
EXPOSE 8080
ENTRYPOINT ["/main"]
```

### Repo-safe mapping

- D3H11_C01: `labs/day3-hour4/01-go-multi-stage-runtime` (Go multi-stage runtime sample)

## D3H11-B11 · 範例三：Java Spring Boot 應用

- Block type: `dockerfile`
- Source lines: `251-268`

### Original lesson block

```dockerfile
# ========== 階段一：建構 ==========
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn package -DskipTests

# ========== 階段二：運行 ==========
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=builder /app/target/*.jar app.jar
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser
EXPOSE 8080
ENTRYPOINT ["java", "-XX:+UseContainerSupport", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]
```

### Repo-safe mapping

- D3H11_C03: `labs/day3-hour4/03-java-springboot-multi-stage` (Java Spring Boot multi-stage sample)

## D3H11-B12 · 進階用法

- Block type: `dockerfile`
- Source lines: `290-300`

### Original lesson block

```dockerfile
# 超過兩個階段
FROM node:20-alpine AS deps       # 階段一：安裝依賴
FROM node:20-alpine AS builder    # 階段二：建構
COPY --from=deps /app/node_modules ./node_modules
FROM nginx:alpine                 # 階段三：運行
COPY --from=builder /app/dist /usr/share/nginx/html

# 從外部 Image 複製
COPY --from=nginx:alpine /etc/nginx/nginx.conf /etc/nginx/nginx.conf
```

### Repo-safe mapping

- reference-only

## D3H11-B13 · 完整流程

- Block type: `command`
- Source lines: `308-325`

### Original lesson block

```bash
# 1. 登入
docker login

# 2. 命名（命名規範：username/image-name:tag）
docker build -t johndoe/my-flask-app:1.0 .
# 或先 build 再 tag
docker tag my-flask-app johndoe/my-flask-app:1.0
docker tag my-flask-app johndoe/my-flask-app:latest

# 3. 推送
docker push johndoe/my-flask-app:1.0
docker push johndoe/my-flask-app:latest

# 4. 任何機器都可拉取使用
docker pull johndoe/my-flask-app:1.0
docker run -d -p 5000:5000 johndoe/my-flask-app:1.0
```

### Repo-safe mapping

- reference-only

## D3H11-B14 · 離線部署（docker save / docker load）

- Block type: `command`
- Source lines: `329-335`

### Original lesson block

```bash
# 匯出成 tar 檔案（用 USB 搬到離線環境）
docker save -o my-flask-app.tar johndoe/my-flask-app:1.0

# 離線環境載入
docker load -i my-flask-app.tar
```

### Repo-safe mapping

- reference-only
