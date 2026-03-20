# day2-hour7

Source file: `../k8s-course-site/src/slides/docker-day2/content/day2-hour7.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D2H7-B01 · 練習一：基礎操作

- Block type: `command`
- Source lines: `21-27`

### Original lesson block

```bash
docker pull httpd:alpine
docker run -d --name apache -p 9090:80 httpd:alpine
curl http://localhost:9090
docker logs apache
docker stop apache && docker rm apache
```

### Repo-safe mapping

- reference-only

## D2H7-B02 · 練習二：進入容器操作

- Block type: `command`
- Source lines: `31-38`

### Original lesson block

```bash
docker run -it --name my-ubuntu ubuntu bash
# 在容器內
apt update && apt install -y curl
curl -I https://www.google.com
exit
docker rm my-ubuntu
```

### Repo-safe mapping

- reference-only

## D2H7-B03 · 練習三：Volume 掛載

- Block type: `command`
- Source lines: `42-50`

### Original lesson block

```bash
mkdir -p ~/practice-site
echo '<h1>Home</h1>' > ~/practice-site/index.html

docker run -d --name practice-web \
  -p 8888:80 \
  -v ~/practice-site:/usr/share/nginx/html:ro \
  nginx:alpine
```

### Repo-safe mapping

- D2H7_C01: `labs/day2-hour7/01-practice-site-bind-mount` (practice-site volume exercise)

## D2H7-B04 · 練習四：多容器管理

- Block type: `command`
- Source lines: `54-60`

### Original lesson block

```bash
docker run -d --name web-nginx -p 8001:80 nginx:alpine
docker run -d --name web-apache -p 8002:80 httpd:alpine
docker ps
docker stop web-nginx web-apache
docker rm web-nginx web-apache
```

### Repo-safe mapping

- reference-only

## D2H7-B05 · 容器無法啟動

- Block type: `command`
- Source lines: `68-71`

### Original lesson block

```bash
docker ps -a              # 查看退出狀態
docker logs <container>   # 查看日誌
```

### Repo-safe mapping

- reference-only

## D2H7-B06 · Port 被佔用

- Block type: `command`
- Source lines: `81-85`

### Original lesson block

```bash
lsof -i :8080
# 或換 port
docker run -d -p 8081:80 nginx
```

### Repo-safe mapping

- reference-only

## D2H7-B07 · 映像檔拉取失敗

- Block type: `command`
- Source lines: `89-92`

### Original lesson block

```bash
docker search nginx   # 確認名稱
docker login          # 登入
```

### Repo-safe mapping

- reference-only

## D2H7-B08 · 磁碟空間不足

- Block type: `command`
- Source lines: `96-99`

### Original lesson block

```bash
docker system df
docker system prune -a
```

### Repo-safe mapping

- reference-only

## D2H7-B09 · Volume 權限問題

- Block type: `command`
- Source lines: `103-107`

### Original lesson block

```bash
chmod -R 777 ~/my-data
# 或
docker run -u $(id -u):$(id -g) ...
```

### Repo-safe mapping

- reference-only

## D2H7-B10 · 架構

- Block type: `text`
- Source lines: `124-126`

### Original lesson block

```text
Docker Client → Docker Daemon → containerd → runc → Container
```

### Repo-safe mapping

- reference-only

## D2H7-B11 · 容器互聯：--link（已不建議）

- Block type: `command`
- Source lines: `174-177`

### Original lesson block

```bash
docker run -d -P --name tomcat03 --link tomcat02 tomcat
docker exec -it tomcat03 ping tomcat02
```

### Repo-safe mapping

- reference-only

## D2H7-B12 · 八、課後作業（自選）

- Block type: `command`
- Source lines: `210-217`

### Original lesson block

```bash
# MySQL 容器練習
docker run -d \
  --name my-mysql \
  -e MYSQL_ROOT_PASSWORD=<set-locally> \
  -p 3306:3306 \
  mysql:8.0
```

### Repo-safe mapping

- reference-only

