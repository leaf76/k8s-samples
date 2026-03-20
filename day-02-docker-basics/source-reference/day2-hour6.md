# day2-hour6

Source file: `../k8s-course-site/src/slides/docker-day2/content/day2-hour6.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D2H6-B01 · 基本流程

- Block type: `command`
- Source lines: `39-44`

### Original lesson block

```bash
docker pull nginx:alpine
docker run -d --name web -p 8080:80 nginx:alpine
docker ps
curl http://localhost:8080
```

### Repo-safe mapping

- reference-only

## D2H6-B02 · 查看日誌與容器內部

- Block type: `command`
- Source lines: `51-54`

### Original lesson block

```bash
docker logs -f web
docker exec -it web /bin/sh
```

### Repo-safe mapping

- reference-only

## D2H6-B03 · 格式解析

- Block type: `text`
- Source lines: `67-69`

### Original lesson block

```text
-p [主機IP:]主機Port:容器Port[/協定]
```

### Repo-safe mapping

- reference-only

## D2H6-B04 · 查看 Port 對應

- Block type: `command`
- Source lines: `85-87`

### Original lesson block

```bash
docker port web
```

### Repo-safe mapping

- reference-only

## D2H6-B05 · 方法一：docker cp

- Block type: `command`
- Source lines: `97-100`

### Original lesson block

```bash
echo '<h1>Hello Docker!</h1>' > index.html
docker cp index.html web:/usr/share/nginx/html/
```

### Repo-safe mapping

- D2H6_C01: `labs/day2-hour6/01-docker-demo-html` (docker-demo static site bind mount)

## D2H6-B06 · 方法二：Volume 掛載（推薦）

- Block type: `command`
- Source lines: `107-112`

### Original lesson block

```bash
docker run -d --name web \
  -p 8080:80 \
  -v ~/docker-demo/html:/usr/share/nginx/html:ro \
  nginx:alpine
```

### Repo-safe mapping

- D2H6_C01: `labs/day2-hour6/01-docker-demo-html` (docker-demo static site bind mount)

## D2H6-B07 · 提取設定檔

- Block type: `command`
- Source lines: `127-129`

### Original lesson block

```bash
docker cp web:/etc/nginx/conf.d/default.conf ~/docker-demo/nginx/
```

### Repo-safe mapping

- D2H6_C02: `labs/day2-hour6/02-custom-nginx-config` (Custom Nginx config mount)

## D2H6-B08 · 掛載自訂設定

- Block type: `command`
- Source lines: `135-141`

### Original lesson block

```bash
docker run -d --name web \
  -p 8080:80 \
  -v ~/docker-demo/website:/usr/share/nginx/html:ro \
  -v ~/docker-demo/nginx/default.conf:/etc/nginx/conf.d/default.conf:ro \
  nginx:alpine
```

### Repo-safe mapping

- D2H6_C02: `labs/day2-hour6/02-custom-nginx-config` (Custom Nginx config mount)

## D2H6-B09 · 熱重載（不重啟容器）

- Block type: `command`
- Source lines: `147-149`

### Original lesson block

```bash
docker exec web nginx -s reload
```

### Repo-safe mapping

- D2H6_C02: `labs/day2-hour6/02-custom-nginx-config` (Custom Nginx config mount)

## D2H6-B10 · 同時運行多個網站

- Block type: `command`
- Source lines: `160-168`

### Original lesson block

```bash
docker run -d --name site-a -p 8081:80 \
  -v ~/docker-demo/site-a:/usr/share/nginx/html:ro \
  nginx:alpine

docker run -d --name site-b -p 8082:80 \
  -v ~/docker-demo/site-b:/usr/share/nginx/html:ro \
  nginx:alpine
```

### Repo-safe mapping

- D2H6_C03: `labs/day2-hour6/03-multi-site-demo` (Multiple Nginx sites on different ports)

## D2H6-B11 · 篩選與管理

- Block type: `command`
- Source lines: `172-175`

### Original lesson block

```bash
docker ps -f ancestor=nginx:alpine
docker stop site-a site-b web
```

### Repo-safe mapping

- D2H6_C03: `labs/day2-hour6/03-multi-site-demo` (Multiple Nginx sites on different ports)

## D2H6-B12 · 八、練習題（3 分鐘）

- Block type: `command`
- Source lines: `181-193`

### Original lesson block

```bash
mkdir -p ~/my-web
echo '<h1>Home</h1>' > ~/my-web/index.html
echo '<h1>About Page</h1>' > ~/my-web/about.html

docker run -d --name my-web \
  -p 80:80 \
  -v ~/my-web:/usr/share/nginx/html:ro \
  nginx:alpine

curl http://localhost/
curl http://localhost/about.html
```

### Repo-safe mapping

- reference-only

