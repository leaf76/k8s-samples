# day2-hour2

Source file: `../k8s-course-site/src/slides/docker-day2/content/day2-hour2.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D2H2-B01 · 為什麼要分開 Client 和 Daemon？

- Block type: `command`
- Source lines: `23-26`

### Original lesson block

```bash
# 連接遠端 Docker
docker -H tcp://192.168.1.100:2375 ps
```

### Repo-safe mapping

- reference-only

## D2H2-B02 · Docker CLI

- Block type: `command`
- Source lines: `34-40`

### Original lesson block

```bash
docker version    # 查看版本
docker info       # 查看系統資訊
docker ps         # 列出容器
docker images     # 列出映像檔
docker run        # 執行容器
```

### Repo-safe mapping

- reference-only

## D2H2-B03 · Docker API

- Block type: `command`
- Source lines: `54-56`

### Original lesson block

```bash
curl --unix-socket /var/run/docker.sock http://localhost/containers/json
```

### Repo-safe mapping

- reference-only

## D2H2-B04 · 架構分層

- Block type: `text`
- Source lines: `71-79`

### Original lesson block

```text
Docker Client
     ↓
Docker Daemon (dockerd)
     ↓
containerd
     ↓
runc（實際執行容器）
```

### Repo-safe mapping

- reference-only

## D2H2-B05 · Image 命名規則

- Block type: `text`
- Source lines: `129-131`

### Original lesson block

```text
[registry-host/][namespace/]repository[:tag]
```

### Repo-safe mapping

- reference-only

## D2H2-B06 · bootfs 與 rootfs

- Block type: `text`
- Source lines: `164-177`

### Original lesson block

```text
完整 Linux：              Docker Image：
┌──────────────────┐
│ 桌面、文件、工具    │   ← 不要
├──────────────────┤
│ 系統服務           │   ← 不要
├──────────────────┤
│ rootfs（基本命令）  │   ← 只要這個（精簡版）
├──────────────────┤
│ kernel + 驅動      │   ← 用宿主機的
├──────────────────┤
│ bootfs             │   ← 用宿主機的
└──────────────────┘
```

### Repo-safe mapping

- reference-only

## D2H2-B07 · Layer 分層結構

- Block type: `text`
- Source lines: `181-191`

### Original lesson block

```text
┌─────────────────────────┐
│   你的應用程式           │  Layer 4
├─────────────────────────┤
│   pip install 套件       │  Layer 3
├─────────────────────────┤
│   安裝 Python            │  Layer 2
├─────────────────────────┤
│   Ubuntu 基礎系統        │  Layer 1
└─────────────────────────┘
```

### Repo-safe mapping

- reference-only

## D2H2-B08 · 七、Storage Driver（8 分鐘）

- Block type: `command`
- Source lines: `225-227`

### Original lesson block

```bash
docker info | grep "Storage Driver"
```

### Repo-safe mapping

- reference-only

