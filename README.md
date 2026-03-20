# K8s Samples

This directory contains small infrastructure and classroom delivery samples.

## Included sample

- Public `nginx` image mirror to GitHub Container Registry: see [docs/ghcr-nginx-mirror.md](docs/ghcr-nginx-mirror.md)

## Quick start

1. Push this directory to the GitHub account that should own the package.
2. Open the `Actions` tab and run `Publish Nginx Image to GHCR`.
3. Use a fixed upstream tag such as `1.27-alpine`.
4. After the first successful publish, open the package page and change the package visibility to `Public`.
5. Share the final pull command with students, for example:

```bash
docker pull ghcr.io/<your-github-username>/course-nginx:k8s-course-v1
```

## Common workflow

1. Set `source_tag` to the upstream image tag you want to mirror.
2. Leave `target_tag` blank if you want the same tag on GHCR.
3. Add `alias_tag` when you want a classroom-friendly tag such as `k8s-course-v1`.
4. Re-run the workflow whenever you want to mirror a newer upstream tag.

Use the full guide in [docs/ghcr-nginx-mirror.md](docs/ghcr-nginx-mirror.md) for field-by-field instructions, local dry-run steps, and package visibility notes.
