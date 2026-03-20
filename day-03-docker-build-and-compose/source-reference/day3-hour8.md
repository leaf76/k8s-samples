# day3-hour8

Source file: `../k8s-course-site/src/slides/docker-day2/content/day3-hour8.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D3H8-B01 · 2.3 -v 掛載語法

- Block type: `command`
- Source lines: `38-41`

### Original lesson block

```bash
docker run -v /home/user/html:/data nginx         # Bind Mount（斜線開頭）
docker run -v my-data:/data nginx                  # Volume（沒有斜線開頭）
```

### Repo-safe mapping

- reference-only

## D3H8-B02 · 3.1 不用 Volume 啟動 MySQL（重現問題）

- Block type: `command`
- Source lines: `66-71`

### Original lesson block

```bash
docker run -d --name mysql-no-volume \
  -e MYSQL_ROOT_PASSWORD=<set-locally> \
  -e MYSQL_DATABASE=school \
  mysql:8.0
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

## D3H8-B03 · 3.2 用 Named Volume 啟動 MySQL（正確做法）

- Block type: `command`
- Source lines: `77-86`

### Original lesson block

```bash
docker volume create mysql-school-data

docker run -d --name mysql-with-volume \
  -e MYSQL_ROOT_PASSWORD=<set-locally> \
  -e MYSQL_DATABASE=school \
  -v mysql-school-data:/var/lib/mysql \
  -p 3306:3306 \
  mysql:8.0
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

## D3H8-B04 · 3.4 用 inspect 查看掛載狀態

- Block type: `command`
- Source lines: `94-97`

### Original lesson block

```bash
docker inspect mysql-with-volume --format '{{json .Mounts}}'
docker volume inspect mysql-school-data
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

## D3H8-B05 · 3.5 升級 MySQL 版本但保留資料

- Block type: `command`
- Source lines: `103-108`

### Original lesson block

```bash
docker run -d --name mysql-with-volume \
  -v mysql-school-data:/var/lib/mysql \
  -p 3306:3306 \
  mysql:8.4   # 只改版本，Volume 不變
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

## D3H8-B06 · 4.1 Named Volume vs Anonymous Volume

- Block type: `command`
- Source lines: `125-128`

### Original lesson block

```bash
docker run -v mysql-data:/var/lib/mysql mysql:8.0   # 具名（推薦）
docker run -v /var/lib/mysql mysql:8.0               # 匿名（避免）
```

### Repo-safe mapping

- reference-only

## D3H8-B07 · 4.4 Volume 管理指令

- Block type: `command`
- Source lines: `143-149`

### Original lesson block

```bash
docker volume create <name>     # 建立
docker volume ls                # 列出
docker volume inspect <name>    # 查看詳情
docker volume rm <name>         # 刪除（安全）
docker volume prune             # 清理（危險！生產禁用）
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

## D3H8-B08 · 4.6 掛載權限：ro 和 rw

- Block type: `command`
- Source lines: `157-160`

### Original lesson block

```bash
docker run -v my-data:/data:ro nginx:alpine    # 唯讀
docker run -v my-data:/data:rw nginx:alpine    # 可讀可寫（預設）
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

## D3H8-B09 · 5.1 兩種語法對比

- Block type: `command`
- Source lines: `168-174`

### Original lesson block

```bash
# -v 語法
docker run -v my-data:/data nginx:alpine

# --mount 語法（官方推薦）
docker run --mount type=volume,source=my-data,target=/data nginx:alpine
```

### Repo-safe mapping

- reference-only

## D3H8-B10 · 6.1 實作：兩個容器共享同一個 Volume

- Block type: `command`
- Source lines: `192-204`

### Original lesson block

```bash
docker volume create shared-data

# Writer：每秒寫一行日誌
docker run -d --name writer \
  -v shared-data:/data \
  busybox sh -c 'while true; do date >> /data/log.txt; sleep 1; done'

# Reader：即時讀取（唯讀掛載）
docker run -it --rm --name reader \
  -v shared-data:/data:ro \
  busybox tail -f /data/log.txt
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

## D3H8-B11 · 7.1 資料庫專用備份（推薦）

- Block type: `command`
- Source lines: `214-222`

### Original lesson block

```bash
# MySQL 備份
docker exec mysql-with-volume \
  mysqldump -uroot -p$MYSQL_ROOT_PASSWORD school > school-backup.sql

# MySQL 還原
docker exec -i mysql-with-volume \
  mysql -uroot -p$MYSQL_ROOT_PASSWORD school < school-backup.sql
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

_Security note: credentials in this block were replaced with placeholders for local use._

## D3H8-B12 · 7.2 通用方法：臨時容器 + tar

- Block type: `command`
- Source lines: `226-238`

### Original lesson block

```bash
# 備份
docker run --rm \
  -v mysql-school-data:/source:ro \
  -v $(pwd):/backup \
  alpine tar czf /backup/mysql-school-data-backup.tar.gz -C /source .

# 還原
docker run --rm \
  -v mysql-school-data:/target \
  -v $(pwd):/backup \
  alpine sh -c "cd /target && tar xzf /backup/mysql-school-data-backup.tar.gz"
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

## D3H8-B13 · 關鍵指令

- Block type: `command`
- Source lines: `261-266`

### Original lesson block

```bash
docker volume create / ls / inspect / rm / prune
docker run -v <volume>:<path>[:ro]
docker run --mount type=volume,source=X,target=Y
docker inspect <container> --format '{{json .Mounts}}'
```

### Repo-safe mapping

- D3H8_C01: `labs/day3-hour8/01-volume-mysql-run` (MySQL named volume with docker run)

