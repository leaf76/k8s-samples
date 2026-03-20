# Multi-Site Demo

Use this lab for the Day 2 multi-container Nginx exercise.

## Suggested commands

```bash
docker run -d --name site-a \
  -p 8081:80 \
  -v "$(pwd)/site-a:/usr/share/nginx/html:ro" \
  nginx:alpine

docker run -d --name site-b \
  -p 8082:80 \
  -v "$(pwd)/site-b:/usr/share/nginx/html:ro" \
  nginx:alpine
```

## Practice goals

- Verify that one image can back multiple independent containers
- Compare `http://localhost:8081` and `http://localhost:8082`
- Use `docker ps -f ancestor=nginx:alpine` to filter the running sites
