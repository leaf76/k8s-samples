# day2-hour4

Source file: `../k8s-course-site/src/slides/docker-day2/content/day2-hour4.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D2H4-B01 · 三個萬能幫助命令

- Block type: `command`
- Source lines: `11-15`

### Original lesson block

```bash
docker version          # 查看版本
docker info             # 查看系統資訊
docker 命令 --help       # 查看任何命令的用法
```

### Repo-safe mapping

- reference-only

## D2H4-B02 · 基本用法

- Block type: `command`
- Source lines: `31-35`

### Original lesson block

```bash
docker pull nginx
docker pull nginx:1.25
docker pull nginx:alpine
```

### Repo-safe mapping

- reference-only

## D2H4-B03 · 完整地址與省略寫法

- Block type: `command`
- Source lines: `49-55`

### Original lesson block

```bash
# 完整寫法
docker pull docker.io/library/nginx:latest

# 省略寫法（等價）
docker pull nginx
```

### Repo-safe mapping

- reference-only

## D2H4-B04 · 搜尋映像檔

- Block type: `command`
- Source lines: `65-68`

### Original lesson block

```bash
docker search mysql
docker search mysql --filter=STARS=3000    # 篩選星數
```

### Repo-safe mapping

- reference-only

## D2H4-B05 · 從其他 Registry 拉取

- Block type: `command`
- Source lines: `72-75`

### Original lesson block

```bash
docker pull gcr.io/google-containers/nginx
docker pull 192.168.1.100:5000/myapp:v1
```

### Repo-safe mapping

- reference-only

## D2H4-B06 · 基本用法

- Block type: `command`
- Source lines: `83-85`

### Original lesson block

```bash
docker images
```

### Repo-safe mapping

- reference-only

## D2H4-B07 · 基本用法

- Block type: `text`
- Source lines: `87-91`

### Original lesson block

```text
REPOSITORY   TAG       IMAGE ID       CREATED       SIZE
nginx        1.25      a6bd71f48f68   2 weeks ago   187MB
ubuntu       22.04     ca2b0f26964c   3 weeks ago   77.9MB
```

### Repo-safe mapping

- reference-only

## D2H4-B08 · 常用參數

- Block type: `command`
- Source lines: `95-100`

### Original lesson block

```bash
docker images nginx          # 篩選特定映像檔
docker images -q             # 只顯示 IMAGE ID
docker images -a             # 顯示所有映像檔（含中間層）
docker images -f dangling=true  # 顯示無 Tag 的映像檔
```

### Repo-safe mapping

- reference-only

## D2H4-B09 · 格式化輸出

- Block type: `command`
- Source lines: `104-106`

### Original lesson block

```bash
docker images --format "{{.Repository}}:{{.Tag}} - {{.Size}}"
```

### Repo-safe mapping

- reference-only

## D2H4-B10 · 刪除映像檔（docker rmi）

- Block type: `command`
- Source lines: `110-115`

### Original lesson block

```bash
docker rmi nginx:1.25              # 刪除指定映像檔
docker rmi -f nginx                # 強制刪除
docker rmi $(docker images -q)     # 刪除所有映像檔
docker image prune                 # 清理 dangling images
```

### Repo-safe mapping

- reference-only

## D2H4-B11 · 基本用法

- Block type: `command`
- Source lines: `125-127`

### Original lesson block

```bash
docker run nginx    # 本機沒有會自動 pull
```

### Repo-safe mapping

- reference-only

## D2H4-B12 · 前景 vs 背景執行

- Block type: `command`
- Source lines: `144-147`

### Original lesson block

```bash
docker run nginx      # 前景，Ctrl+C 停止
docker run -d nginx   # 背景，回傳容器 ID
```

### Repo-safe mapping

- reference-only

## D2H4-B13 · 互動模式

- Block type: `command`
- Source lines: `151-155`

### Original lesson block

```bash
docker run -it ubuntu bash
# -i：保持 STDIN 開啟
# -t：分配偽終端
```

### Repo-safe mapping

- reference-only

## D2H4-B14 · Port Mapping

- Block type: `command`
- Source lines: `163-168`

### Original lesson block

```bash
docker run -d -p 8080:80 nginx    # 指定 Port
docker run -d -P nginx             # 隨機分配 Port
# -p 格式：主機Port:容器Port
# 訪問 http://localhost:8080
```

### Repo-safe mapping

- reference-only

## D2H4-B15 · 組合範例

- Block type: `command`
- Source lines: `172-180`

### Original lesson block

```bash
docker run -d \
  --name web \
  -p 8080:80 \
  -e NGINX_HOST=example.com \
  -v /data/html:/usr/share/nginx/html \
  --restart unless-stopped \
  nginx:1.25
```

### Repo-safe mapping

- reference-only

## D2H4-B16 · docker run 完整流程

- Block type: `text`
- Source lines: `184-193`

### Original lesson block

```text
docker run nginx
        ↓
  本機有 Image？
     /        \
   有          沒有 → Docker Hub pull
   ↓                        ↓
 建立容器              找到 → pull → 建立容器
                       找不到 → 報錯
```

### Repo-safe mapping

- reference-only

## D2H4-B17 · 基本用法

- Block type: `command`
- Source lines: `201-204`

### Original lesson block

```bash
docker ps       # 執行中的容器
docker ps -a    # 所有容器（包含已停止）
```

### Repo-safe mapping

- reference-only

## D2H4-B18 · 基本用法

- Block type: `text`
- Source lines: `206-209`

### Original lesson block

```text
CONTAINER ID   IMAGE   COMMAND   CREATED   STATUS   PORTS                  NAMES
abc123def456   nginx   "..."     5 min     Up       0.0.0.0:8080->80/tcp   my-nginx
```

### Repo-safe mapping

- reference-only

## D2H4-B19 · 常用參數

- Block type: `command`
- Source lines: `213-220`

### Original lesson block

```bash
docker ps -q                    # 只顯示 ID
docker ps -l                    # 最後建立的容器
docker ps -n 3                  # 最近 3 個容器
docker ps -f name=my-nginx      # 篩選名稱
docker ps -f status=running     # 篩選狀態
docker ps -f ancestor=nginx     # 篩選映像檔
```

### Repo-safe mapping

- reference-only

## D2H4-B20 · 格式化輸出

- Block type: `command`
- Source lines: `224-226`

### Original lesson block

```bash
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}"
```

### Repo-safe mapping

- reference-only

## D2H4-B21 · 刪除容器（docker rm）

- Block type: `command`
- Source lines: `230-234`

### Original lesson block

```bash
docker rm 容器ID                           # 刪除已停止的容器
docker rm -f 容器ID                        # 強制刪除（含執行中）
docker rm $(docker ps -aq -f status=exited)  # 刪除所有已停止容器
```

### Repo-safe mapping

- reference-only

## D2H4-B22 · 啟動和停止容器

- Block type: `command`
- Source lines: `238-243`

### Original lesson block

```bash
docker start 容器ID      # 啟動已停止的容器
docker restart 容器ID    # 重啟容器
docker stop 容器ID       # 優雅停止（SIGTERM，10秒後 SIGKILL）
docker kill 容器ID       # 強制停止（立即 SIGKILL）
```

### Repo-safe mapping

- reference-only

## D2H4-B23 · 六、實作練習（3 分鐘）

- Block type: `command`
- Source lines: `249-254`

### Original lesson block

```bash
docker pull nginx:alpine
docker run -d --name test-nginx -p 8080:80 nginx:alpine
docker ps
# 開瀏覽器訪問 http://localhost:8080
```

### Repo-safe mapping

- reference-only

