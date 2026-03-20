# day2-hour5

Source file: `../k8s-course-site/src/slides/docker-day2/content/day2-hour5.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D2H5-B01 · 啟停容器

- Block type: `command`
- Source lines: `27-32`

### Original lesson block

```bash
docker stop my-nginx       # 優雅關閉
docker start my-nginx      # 啟動已停止的容器
docker restart my-nginx    # 重啟
docker kill my-nginx       # 強制終止
```

### Repo-safe mapping

- reference-only

## D2H5-B02 · 暫停/恢復

- Block type: `command`
- Source lines: `39-42`

### Original lesson block

```bash
docker pause my-nginx
docker unpause my-nginx
```

### Repo-safe mapping

- reference-only

## D2H5-B03 · 批次操作

- Block type: `command`
- Source lines: `48-50`

### Original lesson block

```bash
docker stop $(docker ps -q)    # 停止所有容器
```

### Repo-safe mapping

- reference-only

## D2H5-B04 · 刪除容器（docker rm）

- Block type: `command`
- Source lines: `67-71`

### Original lesson block

```bash
docker rm my-nginx             # 刪除已停止的容器
docker rm -f my-nginx          # 強制刪除執行中容器
docker container prune         # 清理所有已停止容器
```

### Repo-safe mapping

- reference-only

## D2H5-B05 · 刪除映像檔（docker rmi）

- Block type: `command`
- Source lines: `79-83`

### Original lesson block

```bash
docker rmi nginx:1.25          # 刪除映像檔
docker rmi -f nginx:1.25       # 強制刪除
docker image prune -a          # 清理所有未使用映像檔
```

### Repo-safe mapping

- reference-only

## D2H5-B06 · 全面清理（docker system prune）

- Block type: `command`
- Source lines: `91-95`

### Original lesson block

```bash
docker system prune            # 全面清理
docker system prune -a         # 更徹底
docker system df               # 查看磁碟使用
```

### Repo-safe mapping

- reference-only

## D2H5-B07 · 基本用法

- Block type: `command`
- Source lines: `107-112`

### Original lesson block

```bash
docker logs my-nginx           # 顯示所有日誌
docker logs -tf my-nginx       # 即時追蹤 + 時間戳
docker logs --tail 100 my-nginx  # 最後 100 行
docker logs --since 1h my-nginx  # 最近 1 小時
```

### Repo-safe mapping

- reference-only

## D2H5-B08 · 日誌儲存與輪替

- Block type: `config`
- Source lines: `120-127`

### Original lesson block

```json
{
  "log-opts": {
    "max-size": "10m",
    "max-file": "3"
  }
}
```

### Repo-safe mapping

- reference-only

## D2H5-B09 · 實測技巧

- Block type: `command`
- Source lines: `133-135`

### Original lesson block

```bash
docker run -d centos /bin/sh -c "while true; do echo hello; sleep 1; done"
```

### Repo-safe mapping

- reference-only

## D2H5-B10 · 基本用法

- Block type: `command`
- Source lines: `146-150`

### Original lesson block

```bash
docker exec -it my-nginx bash      # 進入 shell
docker exec -it my-nginx /bin/sh   # Alpine 用 sh（沒有 bash）
docker exec my-nginx ls /etc/nginx # 執行單一命令（不需要 -it）
```

### Repo-safe mapping

- reference-only

## D2H5-B11 · 進階選項

- Block type: `command`
- Source lines: `156-160`

### Original lesson block

```bash
docker exec -u root my-nginx whoami
docker exec -e MY_VAR=hello my-nginx env
docker exec -w /etc/nginx my-nginx ls
```

### Repo-safe mapping

- reference-only

## D2H5-B12 · 雙向複製

- Block type: `command`
- Source lines: `181-187`

### Original lesson block

```bash
# 主機 → 容器
docker cp ./index.html my-nginx:/usr/share/nginx/html/

# 容器 → 主機
docker cp my-nginx:/etc/nginx/nginx.conf ./nginx.conf
```

### Repo-safe mapping

- D2H6_C02: `labs/day2-hour6/02-custom-nginx-config` (Custom Nginx config mount)

## D2H5-B13 · 使用場景

- Block type: `command`
- Source lines: `194-198`

### Original lesson block

```bash
docker cp my-nginx:/etc/nginx/nginx.conf ./nginx.conf.bak
docker cp ./nginx.conf my-nginx:/etc/nginx/nginx.conf
docker exec my-nginx nginx -s reload
```

### Repo-safe mapping

- D2H6_C02: `labs/day2-hour6/02-custom-nginx-config` (Custom Nginx config mount)

## D2H5-B14 · docker inspect

- Block type: `command`
- Source lines: `214-217`

### Original lesson block

```bash
docker inspect my-nginx
docker inspect -f '{{(index .NetworkSettings.Networks "bridge").IPAddress}}' my-nginx
```

### Repo-safe mapping

- reference-only

## D2H5-B15 · docker stats / docker top

- Block type: `command`
- Source lines: `224-227`

### Original lesson block

```bash
docker stats
docker top my-nginx
```

### Repo-safe mapping

- reference-only

## D2H5-B16 · 基本用法

- Block type: `command`
- Source lines: `238-240`

### Original lesson block

```bash
docker commit -m="描述信息" -a="作者" 容器ID 映像檔名:TAG
```

### Repo-safe mapping

- reference-only

