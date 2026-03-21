# day3-hour15

Source file: `../k8s-course-site/src/slides/docker-day2/content/day3-hour15.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D3H15-B01 · 一、為什麼在 Day 3 最後加這堂（5 分鐘）

- Block type: `text`
- Source lines: `7-21`

### Original lesson block

```text
今天 Day 3 已經學完：

| 小時 | 你學到的能力 | 在這堂怎麼用 |
|------|-------------|--------------|
| Hour 8 | Volume / 資料持久化 | 先知道狀態型服務不能只看容器生命週期 |
| Hour 9 | 自訂網路 / DNS / Port Mapping | 用 `demo-net` 與 Nginx upstream 模擬 Service |
| Hour 10-12 | Dockerfile / build / version tag | 用 `demo-web:v1`、`demo-web:v2` 模擬版本更新 |
| Hour 13-14 | Compose / 多服務編排 | 用多個 container + proxy 看懂 K8s 在幫你自動化什麼 |

> Docker 解決「怎麼跑一個服務」
> Kubernetes 解決「怎麼管理很多個服務」
```

### Repo-safe mapping

- reference-only

## D3H15-B02 · 2.1 用 Day 3 的 Dockerfile 思維建立 image

- Block type: `code`
- Source lines: `29-44`

### Original lesson block

```python
from fastapi import FastAPI
import socket

app = FastAPI()


@app.get("/")
def read_root():
    return {
        "hostname": socket.gethostname(),
        "version": "v1",
    }
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B03 · 2.1 用 Day 3 的 Dockerfile 思維建立 image

- Block type: `config`
- Source lines: `46-50`

### Original lesson block

```txt
fastapi
uvicorn
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B04 · 2.1 用 Day 3 的 Dockerfile 思維建立 image

- Block type: `dockerfile`
- Source lines: `53-63`

### Original lesson block

```dockerfile
FROM python:3.12-slim

WORKDIR /app
COPY . .

RUN pip install fastapi uvicorn

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B05 · 2.2 build + run

- Block type: `command`
- Source lines: `68-72`

### Original lesson block

```bash
docker build -t demo-web:v1 .
docker run -d --name demo-preview -p 18080:8000 demo-web:v1
curl http://localhost:18080
docker rm -f demo-preview
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B06 · 2.3 這段要講的重點

- Block type: `text`
- Source lines: `77-83`

### Original lesson block

```text
| 概念 | 你現在看到的是什麼 |
|------|------------------|
| Image | 模板 |
| Container | 執行中的實例 |
| Version tag | 之後 rolling update 會用到 |
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B07 · 3.1 先建立這堂課共用的內部網路

- Block type: `command`
- Source lines: `91-92`

### Original lesson block

```bash
docker network create demo-net
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B08 · 3.2 啟動三個副本

- Block type: `command`
- Source lines: `106-111`

### Original lesson block

```bash
docker run -d --name web1 --hostname web1 --network demo-net demo-web:v1
docker run -d --name web2 --hostname web2 --network demo-net demo-web:v1
docker run -d --name web3 --hostname web3 --network demo-net demo-web:v1

docker ps
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B09 · 3.3 這時候要講

- Block type: `text`
- Source lines: `122-129`

### Original lesson block

```text
replicas = 3

| 現在手動做的事 | K8s 會怎麼做 |
|---------------|-------------|
| 手動開 3 個 container | 宣告 `replicas: 3` |
| 你自己記得要維持 3 個 | Controller 自動維持 |
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B10 · 3.4 先點出限制

- Block type: `text`
- Source lines: `133-136`

### Original lesson block

```text
- 這三個副本現在只是「存在」
- 還沒有統一入口
- 還沒有負載分流
- 還沒有失敗補機
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B11 · 4.1 先提醒現在的結構

- Block type: `text`
- Source lines: `144-150`

### Original lesson block

```text
- `web1~web3` 都已經在 `demo-net`
- 但外部還沒有單一入口
- 也還沒有誰幫你把流量分給三個副本

**這裡呼應 Hour 9：** `demo-net` 讓容器之間可以直接用名稱互相找到彼此。
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B12 · 4.2 Nginx 當入口

- Block type: `config`
- Source lines: `154-173`

### Original lesson block

```nginx
events {}

http {
    upstream backend {
        server web1:8000;
        server web2:8000;
        server web3:8000;
    }

    server {
        listen 80;

        location / {
            proxy_pass http://backend;
        }
    }
}
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B13 · 4.2 Nginx 當入口

- Block type: `command`
- Source lines: `176-182`

### Original lesson block

```bash
docker run -d \
  --name nginx \
  --network demo-net \
  -p 8080:80 \
  -v $(pwd)/nginx.conf:/etc/nginx/nginx.conf:ro \
  nginx
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B14 · 4.3 驗證負載分流

- Block type: `command`
- Source lines: `191-195`

### Original lesson block

```bash
for i in 1 2 3 4 5 6; do
  curl -s http://localhost:8080
  echo
done
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B15 · 4.4 對照 K8s

- Block type: `text`
- Source lines: `204-209`

### Original lesson block

```text
| 現在手動做的事 | K8s 對應 |
|---------------|----------|
| `web1~web3` 三個 container | Pods |
| `demo-net` 內部互通 | Cluster 內部網路 |
| Nginx upstream | Service / Ingress 前的流量入口 |
| `hostname` 會輪流變 | Load balancing |
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B16 · 5.1 改成 v2

- Block type: `code`
- Source lines: `217-220`

### Original lesson block

```python
"version": "v2"
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B17 · 5.1 改成 v2

- Block type: `command`
- Source lines: `223-224`

### Original lesson block

```bash
docker build -t demo-web:v2 .
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B18 · 5.2 手動更新一個副本

- Block type: `command`
- Source lines: `229-231`

### Original lesson block

```bash
docker stop web1 && docker rm web1
docker run -d --name web1 --hostname web1 --network demo-net demo-web:v2
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B19 · 5.3 這段要講的重點

- Block type: `text`
- Source lines: `242-248`

### Original lesson block

```text
| Docker 手動做法 | K8s 做法 |
|----------------|---------|
| 自己決定先停誰、先換誰 | Deployment 控制更新節奏 |
| 自己確保服務不要全斷 | `maxUnavailable` / `maxSurge` |
| 自己判斷新版本是否穩定 | readiness / rollout 狀態 |
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B20 · 6.1 故意打掉一個副本

- Block type: `command`
- Source lines: `256-257`

### Original lesson block

```bash
docker stop web2
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B21 · 6.2 手動補回去

- Block type: `command`
- Source lines: `268-270`

### Original lesson block

```bash
docker rm web2
docker run -d --name web2 --hostname web2 --network demo-net demo-web:v2
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B22 · 6.3 關鍵句

- Block type: `text`
- Source lines: `275-276`

### Original lesson block

```text
> Docker：你在管系統
> Kubernetes：系統在幫你管
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B23 · 7.1 今天手動做的事，K8s 會自動做

- Block type: `text`
- Source lines: `284-291`

### Original lesson block

```text
| Docker 手動 | K8s |
|------------|-----|
| `docker run` 跑一個服務 | Pod |
| 手動開三台 | Deployment / ReplicaSet |
| Nginx upstream | Service / Ingress |
| 手動版本替換 | Rolling update |
| 手動補機 | Self-healing |
| Named volume | PV / PVC |
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B24 · 7.2 最重要的收尾句

- Block type: `text`
- Source lines: `295-296`

### Original lesson block

```text
> Kubernetes 本質不是全新魔法
> 是把你剛剛手動做的事情「自動化 + 宣告化」
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B25 · 7.3 接 Day 4

- Block type: `text`
- Source lines: `300-302`

### Original lesson block

```text
- 明天不再用手動 `docker run` 模擬
- 會正式看到 `Pod / Deployment / Service`
- 會用 `kubectl` 和 YAML 把今天手動做的事交給 K8s
```

### Repo-safe mapping

- D3H15_C01: `labs/day3-hour15/01-docker-k8s-bridge` (Docker to Kubernetes bridge demo)

## D3H15-B26 · 板書 / PPT 建議

- Block type: `text`
- Source lines: `308-313`

### Original lesson block

```text
1. Day 3 能力到 Hour 15 的對照表
2. `demo-web:v1` → 三副本 → Nginx → `v2` 的流程圖
3. Docker 手動 vs K8s 自動對照表
4. Rolling update 的舊版/新版切換圖
5. Self-healing 問答圖：誰來補副本？
6. Day 4 預告：Pod / Deployment / Service
```

### Repo-safe mapping

- reference-only
