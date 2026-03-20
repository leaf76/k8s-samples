# Mock System Paths Lab

This lab provides safe teaching copies of files that the Day 1 course references as system paths.

## Suggested commands

```bash
cd mock-root
cat etc/hostname
cat -n etc/hosts
less var/log/syslog
tail -n 5 var/log/nginx/access.log
grep -n "ERROR" app/logs/app.log
```

## Mock path mapping

- `mock-root/etc/*` stands in for real `/etc/*`
- `mock-root/var/log/*` stands in for real `/var/log/*`
- `mock-root/app/*` stands in for application files inside a container

Do not copy these files into a real host root filesystem.
