# day1-afternoon

Source file: `../k8s-course-site/src/slides/lesson1-afternoon/index.tsx`

This document preserves the original block order and records how each block maps into repo-safe labs.

## D1A-B01 · cd — 切換目錄

- Block type: `command`
- Source lines: `246-255`

### Original lesson block

```bash
student@server:~$ pwd
/home/student
student@server:~$ cd /etc
student@server:/etc$ pwd
/etc
student@server:/etc$ cd ../
student@server:/$ cd ~
student@server:~$ cd -
/etc
student@server:/etc$
```

### Repo-safe mapping

- D1A_C01: `labs/day1-afternoon/01-workshop-linux-practice` (Workshop navigation and listing)

## D1A-B02 · ls — 目錄列表

- Block type: `command`
- Source lines: `323-330`

### Original lesson block

```bash
$ ls -lah /home/student
total 36K
drwxr-xr-x 4 student student 4.0K Feb 17 09:00 .
drwxr-xr-x 3 root    root    4.0K Feb 17 08:00 ..
-rw-r--r-- 1 student student  220 Feb 17 08:00 .bash_logout
-rw-r--r-- 1 student student 3.7K Feb 17 08:00 .bashrc
drwxr-xr-x 2 student student 4.0K Feb 17 09:30 projects
-rw-rw-r-- 1 student student  512 Feb 17 09:45 notes.txt
```

### Repo-safe mapping

- D1A_C01: `labs/day1-afternoon/01-workshop-linux-practice` (Workshop navigation and listing)

## D1A-B03 · mkdir — 建立目錄

- Block type: `command`
- Source lines: `481-487`

### Original lesson block

```bash
$ mkdir myproject
$ mkdir -p myproject/src/components
$ mkdir -p myproject/{src,docs,tests}
$ ls myproject/
docs  src  tests
$ ls myproject/src/
components
```

### Repo-safe mapping

- D1A_C02: `labs/day1-afternoon/02-project-and-file-ops` (Project skeleton and file operations)

## D1A-B04 · cat — 顯示檔案全部內容

- Block type: `command`
- Source lines: `968-976`

### Original lesson block

```bash
$ cat /etc/hostname
server01

$ cat -n /etc/hosts
     1	127.0.0.1   localhost
     2	127.0.1.1   server01
     3	
     4	# IPv6
     5	::1         localhost
```

### Repo-safe mapping

- D1A_C03: `labs/day1-afternoon/03-system-inspection-mock-paths` (System inspection mock paths)

## D1A-B05 · less — 分頁瀏覽

- Block type: `command`
- Source lines: `1036-1041`

### Original lesson block

```bash
$ less /var/log/syslog
# 進入分頁瀏覽模式
# 用空白鍵往下翻
# 輸入 /error 搜尋錯誤
# 按 n 跳到下一個 error
# 按 q 離開
```

### Repo-safe mapping

- D1A_C03: `labs/day1-afternoon/03-system-inspection-mock-paths` (System inspection mock paths)

## D1A-B06 · wc — 統計工具

- Block type: `command`
- Source lines: `1155-1160`

### Original lesson block

```bash
$ wc /etc/hosts
  9  27 225 /etc/hosts
# 9行, 27個字, 225個字元

$ wc -l /var/log/syslog
4823 /var/log/syslog
```

### Repo-safe mapping

- D1A_C03: `labs/day1-afternoon/03-system-inspection-mock-paths` (System inspection mock paths)

## D1A-B07 · grep — 文字搜尋

- Block type: `command`
- Source lines: `1416-1421`

### Original lesson block

```bash
$ grep -n "error" /var/log/syslog
124: Feb 17 09:23:15 server01 kernel: [error] disk I/O
389: Feb 17 10:45:02 server01 nginx: [error] connect refused

$ grep -c "error" /var/log/syslog
2
```

### Repo-safe mapping

- D1A_C03: `labs/day1-afternoon/03-system-inspection-mock-paths` (System inspection mock paths)

