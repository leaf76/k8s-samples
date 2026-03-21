# day3-hour9

Source file: `../k8s-course-site/src/slides/docker-day2/content/day3-hour9.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D3H9-B01 · 查看現有網路

- Block type: `command`
- Source lines: `29-31`

### Original lesson block

```bash
docker network ls
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B02 · 查看現有網路

- Block type: `text`
- Source lines: `33-38`

### Original lesson block

```text
NETWORK ID     NAME      DRIVER    SCOPE
a1b2c3d4e5f6   bridge    bridge    local
f6e5d4c3b2a1   host      host      local
1a2b3c4d5e6f   none      null      local
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B03 · Host

- Block type: `command`
- Source lines: `51-54`

### Original lesson block

```bash
docker run -d --name web-host --network host nginx:alpine
# 不需要 -p，容器直接用主機的 port 80
```

### Repo-safe mapping

- reference-only

## D3H9-B04 · None

- Block type: `command`
- Source lines: `63-67`

### Original lesson block

```bash
docker run -d --name isolated --network none alpine sleep 3600
docker exec isolated ip addr
# 只有 loopback (127.0.0.1)，無任何對外介面
```

### Repo-safe mapping

- reference-only

## D3H9-B05 · 建立自訂網路

- Block type: `command`
- Source lines: `104-112`

### Original lesson block

```bash
docker network create my-network

# 指定子網段（選用）
docker network create \
  --subnet 192.168.100.0/24 \
  --gateway 192.168.100.1 \
  my-custom-network
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B06 · 實作：容器名稱互連驗證

- Block type: `command`
- Source lines: `116-132`

### Original lesson block

```bash
# 啟動 MySQL，加入自訂網路
docker run -d \
  --name mysql-server \
  --network my-network \
  -e MYSQL_ROOT_PASSWORD=<set-locally> \
  mysql:8.0

# 用名稱 ping MySQL → 成功！
docker run -it --rm --network my-network alpine ping -c 3 mysql-server
# PING mysql-server (172.18.0.2): 56 data bytes ...

# 對比：在預設 bridge 上用名稱 ping → 失敗！
docker run -d --name test-container alpine sleep 3600
docker run -it --rm alpine ping -c 3 test-container
# ping: bad address 'test-container'
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B07 · DNS 原理

- Block type: `command`
- Source lines: `138-141`

### Original lesson block

```bash
docker run -it --rm --network my-network alpine cat /etc/resolv.conf
# nameserver 127.0.0.11
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B08 · 網路別名（--network-alias）

- Block type: `command`
- Source lines: `145-155`

### Original lesson block

```bash
# 給容器額外的 DNS 名稱
docker run -d \
  --name mysql-prod-v8 \
  --network my-network \
  --network-alias db \
  -e MYSQL_ROOT_PASSWORD=<set-locally> \
  mysql:8.0

# mysql-prod-v8 和 db 兩個名稱都可以連
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B09 · 網路別名（--network-alias）

- Block type: `command`
- Source lines: `159-166`

### Original lesson block

```bash
docker run -d --name web1 --network my-network --network-alias web nginx:alpine
docker run -d --name web2 --network my-network --network-alias web nginx:alpine
docker run -d --name web3 --network my-network --network-alias web nginx:alpine

docker run -it --rm --network my-network alpine nslookup web
# Address 1: 172.18.0.4 / Address 2: 172.18.0.5 / Address 3: 172.18.0.6
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B10 · 多網路隔離：前端與後端分離

- Block type: `text`
- Source lines: `172-186`

### Original lesson block

```text
┌──────────── frontend-net ────────────┐
│                                      │
│   ┌─────────┐      ┌─────────────┐  │
│   │  Nginx  │──────│  API Server │  │
│   └─────────┘      └──────┬──────┘  │
└────────────────────────────┼─────────┘
                             │
┌────────────────────────────┼─────────┐
│                            │         │
│   ┌─────────────┐  ┌───────┴─────┐  │
│   │   MySQL     │──│  API Server │  │
│   └─────────────┘  └─────────────┘  │
└──────────── backend-net ─────────────┘
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B11 · 多網路隔離：前端與後端分離

- Block type: `command`
- Source lines: `188-199`

### Original lesson block

```bash
docker network create frontend-net
docker network create backend-net

docker run -d --name db --network backend-net \
  -e MYSQL_ROOT_PASSWORD=<set-locally> mysql:8.0

docker run -d --name api --network backend-net alpine sleep 3600
docker network connect frontend-net api        # 一個容器可同時加入多個網路！

docker run -d --name nginx --network frontend-net nginx:alpine
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B12 · 多網路隔離：前端與後端分離

- Block type: `command`
- Source lines: `203-208`

### Original lesson block

```bash
docker exec api ping -c 2 db       # ✅ 成功（同在 backend-net）
docker exec nginx ping -c 2 api    # ✅ 成功（同在 frontend-net）
docker exec nginx ping -c 2 db     # ❌ 失敗！（不同網路，隔離）
# ping: bad address 'db'
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B13 · 常用指令

- Block type: `command`
- Source lines: `221-231`

### Original lesson block

```bash
docker network ls                              # 列出所有網路
docker network inspect my-network             # 查看詳細資訊
docker network create my-network              # 建立網路
docker network create --subnet 10.0.0.0/24 my-network
docker network rm my-network                  # 刪除網路
docker network prune                          # 清理未使用的網路

docker network connect my-network my-container     # 容器加入網路（可執行中）
docker network disconnect my-network my-container  # 容器離開網路
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B14 · connect / disconnect 實用場景

- Block type: `command`
- Source lines: `237-244`

### Original lesson block

```bash
docker run -d --name debug alpine sleep 3600
docker network connect backend-net debug
docker exec -it debug sh
# ping db / nslookup api / wget http://api:8080/health
docker network disconnect backend-net debug
docker rm -f debug
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B15 · connect / disconnect 實用場景

- Block type: `command`
- Source lines: `248-254`

### Original lesson block

```bash
docker run -d --name web-v1 --network my-network nginx:1.24-alpine
docker run -d --name web-v2 --network my-network nginx:1.25-alpine
# 測試新版沒問題後，移除舊版
docker network disconnect my-network web-v1
docker rm -f web-v1
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B16 · prune 清理

- Block type: `command`
- Source lines: `258-261`

### Original lesson block

```bash
docker network prune
# 只刪除沒有容器使用的自訂網路，預設三個網路不受影響
```

### Repo-safe mapping

- reference-only

## D3H9-B17 · 完整語法

- Block type: `text`
- Source lines: `281-283`

### Original lesson block

```text
-p [host_ip:]host_port:container_port[/protocol]
```

### Repo-safe mapping

- reference-only

## D3H9-B18 · 其他進階用法

- Block type: `command`
- Source lines: `306-318`

### Original lesson block

```bash
# Port 範圍映射
docker run -d -p 8080-8085:80-85 --name range-test alpine sleep 3600

# 多個 port 映射（HTTP + HTTPS）
docker run -d -p 8080:80 -p 8443:443 --name multi-port nginx:alpine

# UDP 協定
docker run -d -p 5353:53/udp --name dns-server alpine sleep 3600

# 同時映射 TCP 和 UDP
docker run -d -p 5353:53/tcp -p 5353:53/udp --name dns-both alpine sleep 3600
```

### Repo-safe mapping

- reference-only

## D3H9-B19 · docker port 指令

- Block type: `command`
- Source lines: `322-330`

### Original lesson block

```bash
docker run -d -p 8080:80 -p 8443:443 --name web nginx:alpine
docker port web
# 80/tcp -> 0.0.0.0:8080
# 443/tcp -> 0.0.0.0:8443

docker port web 80
# 0.0.0.0:8080
```

### Repo-safe mapping

- D3H9_C01: `labs/day3-hour9/01-custom-bridge-and-isolation` (Custom bridge networking and isolation)

## D3H9-B20 · Docker 與防火牆的坑（重要！）

- Block type: `command`
- Source lines: `340-349`

### Original lesson block

```bash
# 方法一：綁定 127.0.0.1（最簡單，推薦）
docker run -d -p 127.0.0.1:3306:3306 mysql:8.0

# 方法二：不做 Port Mapping，走內部網路（最安全）
# 參考第三節的自訂 bridge 方案

# 方法三：設定 Docker 不操作 iptables（進階）
# /etc/docker/daemon.json → {"iptables": false}
```

### Repo-safe mapping

- reference-only

## D3H9-B21 · 常見問題排除

- Block type: `text`
- Source lines: `355-358`

### Original lesson block

```text
Error: driver failed programming external connectivity:
Bind for 0.0.0.0:8080 failed: port is already allocated
```

### Repo-safe mapping

- reference-only

## D3H9-B22 · 常見問題排除

- Block type: `command`
- Source lines: `362-365`

### Original lesson block

```bash
lsof -i :8080
netstat -tlnp | grep 8080
```

### Repo-safe mapping

- reference-only

## D3H9-B23 · 目標架構

- Block type: `text`
- Source lines: `390-402`

### Original lesson block

```text
           瀏覽器
              │
          Port 8080
              │
┌──────── app-network ─────────┐
│                               │
│  ┌──────────┐  ┌───────────┐ │
│  │  MySQL   │──│  Adminer  │ │
│  │（不對外）  │  │(port 8080)│ │
│  └──────────┘  └───────────┘ │
└───────────────────────────────┘
```

### Repo-safe mapping

- reference-only

## D3H9-B24 · 操作步驟

- Block type: `command`
- Source lines: `406-427`

### Original lesson block

```bash
# 1. 建立自訂網路
docker network create app-network

# 2. 啟動 MySQL，不做 Port Mapping
docker run -d \
  --name mysql-db \
  --network app-network \
  -e MYSQL_ROOT_PASSWORD=<set-locally> \
  -e MYSQL_DATABASE=myapp \
  -e MYSQL_USER=appuser \
  -e MYSQL_PASSWORD=<set-locally> \
  -v mysql-data:/var/lib/mysql \
  mysql:8.0

# 3. 啟動 Adminer，做 Port Mapping 對外提供 UI
docker run -d \
  --name adminer \
  --network app-network \
  -p 8080:8080 \
  adminer
```

### Repo-safe mapping

- reference-only

_Security note: credentials in this block were replaced with placeholders for local use._

## D3H9-B25 · 驗證

- Block type: `command`
- Source lines: `431-435`

### Original lesson block

```bash
docker ps
# mysql-db  → PORTS 欄位空白（沒有對外暴露！）
# adminer   → 0.0.0.0:8080->8080/tcp
```

### Repo-safe mapping

- reference-only

## D3H9-B26 · 重點整理

- Block type: `command`
- Source lines: `455-460`

### Original lesson block

```bash
# 清理環境
docker rm -f mysql-db adminer
docker network rm app-network
docker volume rm mysql-data
```

### Repo-safe mapping

- reference-only

## D3H9-B27 · 板書 / PPT 建議

- Block type: `text`
- Source lines: `489-496`

### Original lesson block

```text
容器網路 + Port Mapping 進階
├── 網路三模式：bridge / host / none
├── ★ 自訂 Bridge 網路（內建 DNS）
├── 多網路隔離設計
├── Port Mapping 完整語法
└── 安全性：綁定 IP + 防火牆坑
```

### Repo-safe mapping

- reference-only

## D3H9-B28 · 板書 / PPT 建議

- Block type: `text`
- Source lines: `500-507`

### Original lesson block

```text
預設 bridge             自訂 bridge
✗ 不支援 DNS            ✓ 內建 DNS
✗ 只能用 IP             ✓ 用名稱互連
✗ IP 會變動             ✓ 支援網路別名
→ 不建議使用             ✓ 支援多網路隔離
                         → 永遠用這個！
```

### Repo-safe mapping

- reference-only

## D3H9-B29 · 板書 / PPT 建議

- Block type: `text`
- Source lines: `511-526`

### Original lesson block

```text
        Internet
           │
       ┌───┴───┐
       │ Nginx │  -p 80:80
       └───┬───┘
           │ frontend-net
       ┌───┴───┐
       │  API  │  不做 -p
       └───┬───┘
           │ backend-net
     ┌─────┼─────┐
 ┌───┴───┐ ┌───┴───┐
 │ MySQL │ │ Redis │  都不做 -p
 └───────┘ └───────┘
```

### Repo-safe mapping

- reference-only

## D3H9-B30 · 板書 / PPT 建議

- Block type: `text`
- Source lines: `530-535`

### Original lesson block

```text
-p 8080:80            → 全世界都能連 ⚠️
-p 127.0.0.1:8080:80  → 只有本機能連 🔒
-p 10.0.0.1:8080:80   → 只有指定網路能連 🔐
不做 -p               → 只有同網路容器能連 🔒🔒
```

### Repo-safe mapping

- reference-only

## D3H9-B31 · 板書 / PPT 建議

- Block type: `command`
- Source lines: `541-561`

### Original lesson block

```bash
# 網路管理
docker network ls
docker network create <name>
docker network inspect <name>
docker network rm <name>
docker network prune
docker network connect <network> <container>
docker network disconnect <network> <container>

# 啟動容器時指定網路 / 別名
docker run --network <name> --name <container> <image>
docker run --network <name> --network-alias <alias> <image>

# Port Mapping
docker run -p <host_port>:<container_port> <image>
docker run -p 127.0.0.1:<host_port>:<container_port> <image>
docker run -p <host_port>:<container_port>/udp <image>
docker run -P <image>                    # 隨機分配 port
docker port <container>                  # 查看 port 映射
```

### Repo-safe mapping

- reference-only
