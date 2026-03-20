# K8s Samples

This repository contains classroom support material and small infrastructure samples.

## Included sample

- Public container image mirror to GitHub Container Registry: see [docs/ghcr-container-mirror.md](docs/ghcr-container-mirror.md)

## Course samples

- Day 01 Linux basics: [day-01-linux-basics/](day-01-linux-basics/)
- Day 02 Docker basics: [day-02-docker-basics/](day-02-docker-basics/)
- Day 03 Docker build and compose: [day-03-docker-build-and-compose/](day-03-docker-build-and-compose/)

Each day now uses the same layout:

- `source-reference/`: source-faithful lesson blocks in original order
- `labs/`: repo-safe runnable folders linked back to source block IDs

Use each day's `source-reference/source-map.md` as the authoritative mapping table when reviewing how a repo file relates to the original course material.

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
