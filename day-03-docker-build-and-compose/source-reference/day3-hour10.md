# day3-hour10

Source file: `../k8s-course-site/src/slides/docker-day2/content/day3-hour10.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D3H10-B01 · 用 docker history 偷看別人的 Dockerfile

- Block type: `command`
- Source lines: `40-43`

### Original lesson block

```bash
docker history nginx:latest
docker history --no-trunc nginx:latest  # 看完整指令
```

### Repo-safe mapping

- reference-only

## D3H10-B02 · 建立第一個 Dockerfile

- Block type: `dockerfile`
- Source lines: `55-60`

### Original lesson block

```dockerfile
# 我的第一個 Dockerfile
FROM ubuntu:22.04
RUN apt-get update && apt-get install -y curl
CMD ["curl", "--version"]
```

### Repo-safe mapping

- D3H10_C01: `labs/day3-hour10/01-first-dockerfile` (First Dockerfile build)

## D3H10-B03 · docker build 與 Build Context

- Block type: `command`
- Source lines: `70-72`

### Original lesson block

```bash
docker build -t my-curl:v1 .
```

### Repo-safe mapping

- D3H10_C01: `labs/day3-hour10/01-first-dockerfile` (First Dockerfile build)

## D3H10-B04 · 觀察建構輸出（理解 Layer）

- Block type: `text`
- Source lines: `81-86`

### Original lesson block

```text
Step 1/3 : FROM ubuntu:22.04        → 基礎 Layer
Step 2/3 : RUN apt-get install...   → 新 Layer（Running in <暫時容器>，跑完刪掉）
Step 3/3 : CMD ["curl", "--version"] → 新 Layer
Successfully tagged my-curl:v1
```

### Repo-safe mapping

- D3H10_C01: `labs/day3-hour10/01-first-dockerfile` (First Dockerfile build)

## D3H10-B05 · Build Cache 的威力

- Block type: `text`
- Source lines: `94-98`

### Original lesson block

```text
Step 1/3 : FROM ubuntu:22.04         → Using cache ✅
Step 2/3 : RUN apt-get install curl  → Using cache ✅
Step 3/3 : CMD ["curl", "-V"]        → 重新執行（內容改了）
```

### Repo-safe mapping

- D3H10_C01: `labs/day3-hour10/01-first-dockerfile` (First Dockerfile build)

## D3H10-B06 · 3.1 FROM：一切的起點

- Block type: `dockerfile`
- Source lines: `110-116`

### Original lesson block

```dockerfile
FROM python:3.11        # 完整版（~900MB）
FROM node:20-slim       # 精簡版（推薦生產環境）
FROM alpine:3.18        # 極小 Linux（注意 musl libc 相容性）
FROM python@sha256:abc123...  # Digest 指定（百分之百可重現）
FROM scratch            # 完全空白（給靜態編譯的二進位檔用）
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B07 · 3.2 RUN：在建構過程中執行命令

- Block type: `dockerfile`
- Source lines: `122-128`

### Original lesson block

```dockerfile
# ✅ 好的寫法：合併成一個 RUN，同步清理暫存
RUN apt-get update && apt-get install -y \
    curl \
    vim \
    && rm -rf /var/lib/apt/lists/*
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B08 · 3.2 RUN：在建構過程中執行命令

- Block type: `dockerfile`
- Source lines: `130-136`

### Original lesson block

```dockerfile
# ❌ 不好的寫法：四個 RUN = 四個 Layer，清理無效
RUN apt-get update
RUN apt-get install -y curl
RUN apt-get install -y vim
RUN rm -rf /var/lib/apt/lists/*
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B09 · 3.3 COPY vs ADD：複製檔案進 Image

- Block type: `dockerfile`
- Source lines: `144-150`

### Original lesson block

```dockerfile
COPY requirements.txt .      # 複製單一檔案
COPY src/ /app/src/           # 複製整個目錄
COPY *.py /app/               # 萬用字元

ADD app.tar.gz /app/          # 自動解壓 tar（ADD 獨有）
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B10 · 3.4 WORKDIR：設定工作目錄

- Block type: `dockerfile`
- Source lines: `163-167`

### Original lesson block

```dockerfile
WORKDIR /app
RUN pwd          # 輸出：/app
COPY . .         # 等同於 COPY . /app/
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B11 · 3.4 WORKDIR：設定工作目錄

- Block type: `dockerfile`
- Source lines: `171-179`

### Original lesson block

```dockerfile
# ❌ 每個 RUN 是獨立 shell，cd 效果不持續
RUN cd /app
RUN pwd          # 輸出 /，不是 /app！

# ✅ 正確
WORKDIR /app
RUN pwd          # 輸出 /app
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B12 · 3.5 ENV vs ARG：環境變數 vs 建構參數

- Block type: `dockerfile`
- Source lines: `187-193`

### Original lesson block

```dockerfile
ENV APP_VERSION=1.0.0       # 執行時也存在
ENV NODE_ENV=production

ARG PYTHON_VERSION=3.11     # 只在建構時存在
FROM python:${PYTHON_VERSION}
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B13 · 3.5 ENV vs ARG：環境變數 vs 建構參數

- Block type: `command`
- Source lines: `195-198`

### Original lesson block

```bash
docker run -e NODE_ENV=development my-app        # 覆蓋 ENV
docker build --build-arg PYTHON_VERSION=3.10 .   # 覆蓋 ARG
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B14 · 3.5 ENV vs ARG：環境變數 vs 建構參數

- Block type: `dockerfile`
- Source lines: `209-212`

### Original lesson block

```dockerfile
ARG APP_VERSION=1.0.0
ENV APP_VERSION=$APP_VERSION
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B15 · 3.6 EXPOSE：宣告埠號

- Block type: `dockerfile`
- Source lines: `218-221`

### Original lesson block

```dockerfile
EXPOSE 80
EXPOSE 3000
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B16 · CMD：容器的「預設命令」

- Block type: `dockerfile`
- Source lines: `233-236`

### Original lesson block

```dockerfile
FROM ubuntu:22.04
CMD ["echo", "Hello World"]
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B17 · CMD：容器的「預設命令」

- Block type: `command`
- Source lines: `238-242`

### Original lesson block

```bash
docker run demo-cmd                  # → Hello World（執行 CMD）
docker run demo-cmd echo "Goodbye"   # → Goodbye（CMD 被完全覆蓋）
docker run demo-cmd ls -la           # → 目錄列表（CMD 完全消失）
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B18 · ENTRYPOINT：容器的「主程序」

- Block type: `dockerfile`
- Source lines: `248-251`

### Original lesson block

```dockerfile
FROM ubuntu:22.04
ENTRYPOINT ["echo", "Hello"]
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B19 · ENTRYPOINT：容器的「主程序」

- Block type: `command`
- Source lines: `253-257`

### Original lesson block

```bash
docker run demo-ep               # → Hello
docker run demo-ep World         # → Hello World（參數被附加！）
docker run demo-ep Docker rocks  # → Hello Docker rocks
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B20 · CMD + ENTRYPOINT 搭配使用（最精華！）

- Block type: `dockerfile`
- Source lines: `263-266`

### Original lesson block

```dockerfile
ENTRYPOINT ["python", "app.py"]   # 固定主程序
CMD ["--port", "8080"]             # 可變的預設參數
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B21 · CMD + ENTRYPOINT 搭配使用（最精華！）

- Block type: `command`
- Source lines: `268-271`

### Original lesson block

```bash
docker run my-app                  # → python app.py --port 8080
docker run my-app --port 3000      # → python app.py --port 3000
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B22 · Shell Form vs Exec Form（必用 Exec Form！）

- Block type: `text`
- Source lines: `275-282`

### Original lesson block

```text
# Exec Form 的程序樹（正確）
PID 1: python app.py   ← 你的程式直接收到 SIGTERM，優雅退出

# Shell Form 的程序樹（危險）
PID 1: /bin/sh -c "python app.py"   ← shell 不轉發 SIGTERM
  └── PID 7: python app.py           ← 你的程式收不到信號，被強制 SIGKILL
```

### Repo-safe mapping

- reference-only

## D3H10-B23 · 3.8 USER：指定執行身份

- Block type: `dockerfile`
- Source lines: `300-305`

### Original lesson block

```dockerfile
# 先用 root 安裝，再切換到非 root 使用者
RUN groupadd -r appuser && useradd -r -g appuser appuser
USER appuser
CMD ["python", "app.py"]
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B24 · 3.9 VOLUME：在 Dockerfile 中宣告掛載點

- Block type: `dockerfile`
- Source lines: `311-313`

### Original lesson block

```dockerfile
VOLUME /var/lib/mysql   # 若用戶不用 -v 掛載，Docker 自動建立匿名 Volume
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B25 · 3.10 HEALTHCHECK：健康檢查

- Block type: `dockerfile`
- Source lines: `319-322`

### Original lesson block

```dockerfile
HEALTHCHECK --interval=30s --timeout=3s --retries=3 --start-period=5s \
  CMD curl -f http://localhost/ || exit 1
```

### Repo-safe mapping

- D3H10_C02: `labs/day3-hour10/02-dockerfile-fundamentals` (Dockerfile instruction samples)

## D3H10-B26 · 專案結構

- Block type: `text`
- Source lines: `357-362`

### Original lesson block

```text
flask-docker-demo/
├── app.py
├── requirements.txt
└── Dockerfile
```

### Repo-safe mapping

- D3H10_C03: `labs/day3-hour10/03-flask-dockerfile-basic` (Flask Dockerfile with cache-friendly ordering)

## D3H10-B27 · 專案結構

- Block type: `text`
- Source lines: `365-367`

### Original lesson block

```text
flask==3.0.0
```

### Repo-safe mapping

- D3H10_C03: `labs/day3-hour10/03-flask-dockerfile-basic` (Flask Dockerfile with cache-friendly ordering)

## D3H10-B28 · Dockerfile（含 Cache 最佳化）

- Block type: `dockerfile`
- Source lines: `371-389`

### Original lesson block

```dockerfile
FROM python:3.11-slim

WORKDIR /app

# 先複製依賴檔並安裝（利用 Cache）
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 再複製程式碼（常變動，放後面）
COPY app.py .

EXPOSE 5000

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:5000/health')" || exit 1

CMD ["python", "app.py"]
```

### Repo-safe mapping

- D3H10_C03: `labs/day3-hour10/03-flask-dockerfile-basic` (Flask Dockerfile with cache-friendly ordering)

## D3H10-B29 · 建構與驗證

- Block type: `command`
- Source lines: `401-406`

### Original lesson block

```bash
docker build -t flask-demo:v1 .
docker run -d -p 5000:5000 --name my-flask flask-demo:v1
curl http://localhost:5000
# → {"hostname": "...", "message": "Hello from Docker!", "version": "1.0.0"}
```

### Repo-safe mapping

- D3H10_C03: `labs/day3-hour10/03-flask-dockerfile-basic` (Flask Dockerfile with cache-friendly ordering)

## D3H10-B30 · 體驗 Build Cache 的威力

- Block type: `text`
- Source lines: `412-415`

### Original lesson block

```text
Step 1-4: Using cache ✅（FROM、WORKDIR、COPY requirements、pip install 全部快取）
Step 5:   重新執行（app.py 改了）
```

### Repo-safe mapping

- D3H10_C03: `labs/day3-hour10/03-flask-dockerfile-basic` (Flask Dockerfile with cache-friendly ordering)

## D3H10-B31 · 體驗 Build Cache 的威力

- Block type: `dockerfile`
- Source lines: `421-430`

### Original lesson block

```dockerfile
# ❌ Cache 不友善：改任何檔案都會重跑 pip install
COPY . .
RUN pip install --no-cache-dir -r requirements.txt

# ✅ Cache 友善：只有 requirements.txt 改了才重跑 pip install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
```

### Repo-safe mapping

- D3H10_C03: `labs/day3-hour10/03-flask-dockerfile-basic` (Flask Dockerfile with cache-friendly ordering)

