# day2-hour1

Source file: `../k8s-course-site/src/slides/docker-day2/content/day2-hour1.md`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D2H1-B01 · 容器 vs 虛擬機

- Block type: `text`
- Source lines: `81-93`

### Original lesson block

```text
虛擬機：                    容器：
┌─────────┐ ┌─────────┐   ┌─────────┐ ┌─────────┐
│  App A  │ │  App B  │   │  App A  │ │  App B  │
├─────────┤ ├─────────┤   ├─────────┤ ├─────────┤
│ Guest OS│ │ Guest OS│   │  Libs   │ │  Libs   │
└─────────┘ └─────────┘   └─────────┘ └─────────┘
┌─────────────────────┐   ┌─────────────────────┐
│     Hypervisor      │   │   Container Engine  │
├─────────────────────┤   ├─────────────────────┤
│      Host OS        │   │      Host OS        │
└─────────────────────┘   └─────────────────────┘
```

### Repo-safe mapping

- reference-only

## D2H1-B02 · Docker 架構

- Block type: `text`
- Source lines: `161-170`

### Original lesson block

```text
docker run hello-world
        ↓
  本機有 Image？
     /        \
   有          沒有 → Docker Hub 下載
   ↓                        ↓
 直接運行              找到 → 下載 → 運行
                       找不到 → 報錯
```

### Repo-safe mapping

- reference-only

