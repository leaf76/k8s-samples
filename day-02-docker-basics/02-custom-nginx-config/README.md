# Custom Nginx Config

Use this lab for the Day 2 exercise where students mount both a website directory and a custom `default.conf`.

## Suggested commands

```bash
docker run -d --name config-web \
  -p 8080:80 \
  -v "$(pwd)/website:/usr/share/nginx/html:ro" \
  -v "$(pwd)/nginx/default.conf:/etc/nginx/conf.d/default.conf:ro" \
  nginx:alpine
```

After editing the config, reload without recreating the container:

```bash
docker exec config-web nginx -s reload
```

## Practice goals

- Compare the mounted `website/` content with the practice-site lab
- Inspect how `location /health` is handled by the custom config
- Observe that config changes require `nginx -s reload`
