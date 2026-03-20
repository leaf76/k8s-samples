# day2-hour3

Source file: `../k8s-course-site/src/slides/docker-day2/content/day2-hour3.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D2H3-B01 · 為什麼這些需求？

- Block type: `text`
- Source lines: `25-39`

### Original lesson block

```text
Docker on Windows/Mac：
┌───────────────────────┐
│   Docker CLI          │
├───────────────────────┤
│   WSL 2 / Hyper-V     │
│  ┌─────────────────┐  │
│  │  Linux VM       │  │
│  │  Docker Daemon  │  │
│  │  容器、映像檔   │  │
│  └─────────────────┘  │
├───────────────────────┤
│   Host OS 核心        │
└───────────────────────┘
```

### Repo-safe mapping

- reference-only

## D2H3-B02 · 檢查系統資訊

- Block type: `command`
- Source lines: `43-47`

### Original lesson block

```bash
uname -r
cat /etc/os-release
uname -m
```

### Repo-safe mapping

- reference-only

## D2H3-B03 · Ubuntu（課堂主線）

- Block type: `command`
- Source lines: `55-80`

### Original lesson block

```bash
# 1. 移除舊版套件（若曾安裝）
sudo apt-get remove -y docker docker-engine docker.io containerd runc

# 2. 更新並安裝工具
sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg

# 3. 加入 GPG 金鑰
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# 4. 加入 Repository
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | sudo tee /etc/apt/sources.list.d/docker.list

# 5. 更新套件索引並安裝 Docker
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# 6. 啟動
sudo systemctl start docker
sudo systemctl enable docker

# 7. 驗證
sudo docker run hello-world
```

### Repo-safe mapping

- reference-only

## D2H3-B04 · 讓非 root 使用者執行 Docker

- Block type: `command`
- Source lines: `84-88`

### Original lesson block

```bash
sudo usermod -aG docker $USER
newgrp docker  # 或重新登入
docker run hello-world  # 不用 sudo 了
```

### Repo-safe mapping

- reference-only

## D2H3-B05 · 基本命令

- Block type: `command`
- Source lines: `131-135`

### Original lesson block

```bash
docker --version     # 簡單版本
docker version       # 詳細版本（Client + Server）
docker info          # 系統資訊
```

### Repo-safe mapping

- reference-only

## D2H3-B06 · 測試容器

- Block type: `command`
- Source lines: `139-145`

### Original lesson block

```bash
# hello-world
docker run hello-world

# 互動式 Ubuntu
docker run -it ubuntu bash
```

### Repo-safe mapping

- reference-only

## D2H3-B07 · 命令列登入

- Block type: `command`
- Source lines: `169-174`

### Original lesson block

```bash
docker login
# 輸入 Username 和 Password

docker logout  # 登出
```

### Repo-safe mapping

- reference-only

## D2H3-B08 · 七、設定映像加速（5 分鐘）

- Block type: `config`
- Source lines: `184-191`

### Original lesson block

```json
// /etc/docker/daemon.json
{
  "registry-mirrors": [
    "https://docker.mirrors.ustc.edu.cn"
  ]
}
```

### Repo-safe mapping

- reference-only

## D2H3-B09 · 七、設定映像加速（5 分鐘）

- Block type: `command`
- Source lines: `193-196`

### Original lesson block

```bash
sudo systemctl restart docker
docker info | grep -A 5 "Registry Mirrors"
```

### Repo-safe mapping

- reference-only

