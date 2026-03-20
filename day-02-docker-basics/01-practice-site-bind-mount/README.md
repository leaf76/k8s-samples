# Practice Site Bind Mount

Use this lab for the Day 2 static-site bind-mount exercise.

## Suggested commands

```bash
docker run -d --name practice-web \
  -p 8888:80 \
  -v "$(pwd)/html:/usr/share/nginx/html:ro" \
  nginx:alpine
```

Then open `http://localhost:8888`.

## Practice goals

- Confirm that the host `html/` directory maps into the Nginx document root
- Edit `index.html` or `about.html` on the host and refresh the browser
- Inspect the mount with `docker inspect practice-web`
