# K8s Samples

This directory contains small infrastructure and classroom delivery samples.

## Included sample

- Public `nginx` image mirror to GitHub Container Registry: see [docs/ghcr-nginx-mirror.md](docs/ghcr-nginx-mirror.md)

## How to use this directory

1. Initialize a git repository if needed.
2. Push it to the GitHub account that should own the container package.
3. Run the manual GitHub Actions workflow to mirror `nginx` into `ghcr.io`.
