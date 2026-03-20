# K8s Samples

This directory contains small infrastructure and classroom delivery samples.

## Included sample

- Public container image mirror to GitHub Container Registry: see [docs/ghcr-container-mirror.md](docs/ghcr-container-mirror.md)

## Course samples

- Day 01 Linux basics: [day-01-linux-basics/](day-01-linux-basics/)
- Day 02 Docker basics: [day-02-docker-basics/](day-02-docker-basics/)
- Day 03 Docker build and compose: [day-03-docker-build-and-compose/](day-03-docker-build-and-compose/)

Each day directory uses numbered lab folders so the order stays stable in GitHub, Finder, and shell listings.

## Quick start

1. Push this directory to the GitHub account that should own the package.
2. Open the `Actions` tab and run `Publish Container Image to GHCR`.
3. Use `nginx + 1.27-alpine` or `mysql + 8.4` as the upstream image and tag.
4. After the first successful publish, open the package page and change the package visibility to `Public`.
5. Share the final pull command with students, for example:

```bash
docker pull ghcr.io/<your-github-username>/course-nginx:k8s-course-v1
```

```bash
docker pull ghcr.io/<your-github-username>/course-mysql:mysql-course-v1
```

## Common workflow

1. Set `source_image` and `source_tag` to the upstream image you want to mirror.
2. Leave `target_tag` blank if you want the same tag on GHCR.
3. Add `alias_tag` when you want a classroom-friendly tag such as `k8s-course-v1` or `mysql-course-v1`.
4. Re-run the workflow whenever you want to mirror a newer upstream tag.

Use the full guide in [docs/ghcr-container-mirror.md](docs/ghcr-container-mirror.md) for field-by-field instructions, `nginx` and `mysql` examples, local dry-run steps, and package visibility notes.
